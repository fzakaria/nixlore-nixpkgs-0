From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rime-wanxiang: remove buildPhase and close to upstream
Date: Thu, 04 Sep 2025 12:16:28 +0000
Message-ID: <437189.rc2321888355@nixpkgs.nixlore.dev>
In-Reply-To: <437189.rc2310277121@nixpkgs.nixlore.dev>
References: <437189@nixpkgs.nixlore.dev> <437189.rc2310277121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437189#discussion_r2321888355
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -18,38 +16,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    installPhase = ''
>      runHook preInstall
>  
> -    dst=$out/share/rime-data
> -    mkdir -p $dst
> +    rm -rf README.md .git* custom LICENSE
>  
> -    rm -r .github custom LICENSE squirrel.yaml weasel.yaml *.md *.trime.yaml

It's done, PTAL, Thanks!
