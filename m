From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.krohnkite: moved to codeberg.org
Date: Mon, 15 Dec 2025 13:00:34 +0000
Message-ID: <471015.rc2619332335@nixpkgs.nixlore.dev>
In-Reply-To: <471015.patch.3009b7c3972a@nixpkgs.nixlore.dev>
References: <471015@nixpkgs.nixlore.dev> <471015.patch.3009b7c3972a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471015#discussion_r2619332335
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -26,9 +27,8 @@ buildNpmPackage (finalAttrs: {
>    nodejs = nodejs_22;
>  
>    nativeBuildInputs = [
> -    kpackage
> +    kdePackages.kpackage
>      zip
> -    kwin

(see above)
