From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpilot-ng: fix build with gcc15
Date: Sat, 03 Jan 2026 17:15:17 +0000
Message-ID: <476629.rc2659035005@nixpkgs.nixlore.dev>
In-Reply-To: <476629.rc2658993990@nixpkgs.nixlore.dev>
References: <476629@nixpkgs.nixlore.dev> <476629.rc2658993990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476629#discussion_r2659035005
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

if you think this need to be changed, i invite you to open an issue discussing why `unstable` should be renamed as `untagged` (or any other change). In the mean time, I think it is best to apply the current convention
