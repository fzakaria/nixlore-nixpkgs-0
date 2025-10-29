From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zizmor: 1.15.2 -> 1.16.1
Date: Wed, 29 Oct 2025 11:46:38 +0000
Message-ID: <455276.rc2472689273@nixpkgs.nixlore.dev>
In-Reply-To: <455276.patch.1c274bf581e6@nixpkgs.nixlore.dev>
References: <455276@nixpkgs.nixlore.dev> <455276.patch.1c274bf581e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455276#discussion_r2472689273
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
> @@ -10,16 +10,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "zizmor";
> -  version = "1.15.2";
> +  version = "1.16.0";

**note**:

https://github.com/zizmorcore/zizmor/releases/tag/v1.16.1

Upstream released version 1.16.1, which appears to address a new behavior introduced in 1.16.0.
However, the update seems an enhancement to user information rather than a bug fix.
So, the use of 1.16.0 is not a blocking factor for merging this PR.
