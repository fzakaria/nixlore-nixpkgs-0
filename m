From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rime-wanxiang: remove buildPhase and close to upstream
Date: Fri, 29 Aug 2025 14:10:26 +0000
Message-ID: <437189.rc2310277121@nixpkgs.nixlore.dev>
In-Reply-To: <437189.patch.72e9aec8ccee@nixpkgs.nixlore.dev>
References: <437189@nixpkgs.nixlore.dev> <437189.patch.72e9aec8ccee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437189#discussion_r2310277121
X-GitHub-Login: rc-zb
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

It is a good practice to keep the installation as close to the upstream as possible. But please mark this change, preferably in an extra commit.
