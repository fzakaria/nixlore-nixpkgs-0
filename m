From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpilot-ng: fix build with gcc15
Date: Sat, 03 Jan 2026 16:44:24 +0000
Message-ID: <476629.rc2659019644@nixpkgs.nixlore.dev>
In-Reply-To: <476629.rc2658993990@nixpkgs.nixlore.dev>
References: <476629@nixpkgs.nixlore.dev> <476629.rc2658993990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476629#discussion_r2659019644
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blobby/package.nix b/pkgs/by-name/bl/blobby/package.nix
> @@ -17,11 +17,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "blobby-volley";
> -  version = "1.1.1";
> +  version = "1.1.1-untagged-2025-07-26";

There is only a single package which uses `untagged` in the whole repository.
It is also self-merged by you:
- https://github.com/NixOS/nixpkgs/commit/88bf350b1d3de0f3d674b699b372f4366b95dcbf
