From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Mon, 06 Jul 2026 07:37:31 +0000
Message-ID: <534694.rc3527129891@nixpkgs.nixlore.dev>
In-Reply-To: <534694.rc3522931523@nixpkgs.nixlore.dev>
References: <534694@nixpkgs.nixlore.dev> <534694.rc3522931523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694#discussion_r3527129891
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
> @@ -10,13 +10,13 @@
> [...]
> +  pname = "cosmic-app-library";
>    version = "1.1.0";
>  
>    # nixpkgs-update: no auto update
>    src = fetchFromGitHub {
>      owner = "pop-os";
> -    repo = "cosmic-applibrary";
> +    repo = "cosmic-app-library";

Rebased on top of latest `master`, should be good now.
