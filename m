From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gelasio: unstable-2022-06-09 -> unstable-2025-06-30
Date: Fri, 31 Oct 2025 09:06:17 +0000
Message-ID: <441907.rc2480623123@nixpkgs.nixlore.dev>
In-Reply-To: <441907.patch.35ae775d6b6b@nixpkgs.nixlore.dev>
References: <441907@nixpkgs.nixlore.dev> <441907.patch.35ae775d6b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441907#discussion_r2480623123
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gelasio/package.nix b/pkgs/by-name/ge/gelasio/package.nix
> @@ -6,13 +6,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "gelasio";
> -  version = "0-unstable-2022-06-09";
> +  version = "0-unstable-2025-06-30";

**suggestion (non-blocking)**:

>It feels better than picking an arbitrary commit to update to

I agree with your approach. 👍 
To make future updates easier, I suggest adding an `updateScript` to this package, which would enable the [update bot](https://github.com/nix-community/nixpkgs-update) to create automated PRs.
