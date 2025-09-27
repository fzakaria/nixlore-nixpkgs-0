From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sat, 27 Sep 2025 04:16:10 +0000
Message-ID: <445674.rc2383835979@nixpkgs.nixlore.dev>
In-Reply-To: <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2383835979
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -47,13 +68,16 @@ melpaBuild (finalAttrs: {
> [...]
> +      --replace "@deps-mod@" "${deps-mod}" \
> +      --replace "@load-path-mod@" "${load-path-mod}"
>    '';
>  
> -  # TODO: use installBin as soon as installBin arrives Master branch
>    postInstall = ''
> -    install -D -t $out/bin bin/cask
> +    installBin bin/cask

nit: could use an extra commit for this
