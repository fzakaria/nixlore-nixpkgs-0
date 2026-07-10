From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Fri, 10 Jul 2026 03:04:33 +0000
Message-ID: <526315.rc3556116366@nixpkgs.nixlore.dev>
In-Reply-To: <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev> <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#discussion_r3556116366
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
> @@ -172,14 +193,13 @@ in
> [...]
>  buildFHSEnv {
>    inherit (derivation) pname version;
>  
>    targetPkgs = pkgs': [
>      curl
>      derivation
> -    noto-fonts-cjk-sans
> +    libGL

is libGL added to solve a problem?
