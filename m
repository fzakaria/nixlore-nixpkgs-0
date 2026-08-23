From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: electron_41 -> electron_43
Date: Sun, 23 Aug 2026 19:24:53 +0000
Message-ID: <555732.rc3839382766@nixpkgs.nixlore.dev>
In-Reply-To: <555732.patch.d2552b6d4591@nixpkgs.nixlore.dev>
References: <555732@nixpkgs.nixlore.dev> <555732.patch.d2552b6d4591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555732#discussion_r3839382766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
> @@ -30,17 +30,18 @@ let
>  
>    patches = [
>      ./remove-rpm-deb-and-macos-package-generation.patch
> +    ./update-electron-from-41.7.2-43.4.1.patch

We probably cannot fetchpatch it, but nice that it is merged upstream
