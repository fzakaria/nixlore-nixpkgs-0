From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: fix static site export
Date: Tue, 13 Oct 2026 15:02:24 +0000
Message-ID: <570268.rc4260324458@nixpkgs.nixlore.dev>
In-Reply-To: <570268.patch.1b3de3422458@nixpkgs.nixlore.dev>
References: <570268@nixpkgs.nixlore.dev> <570268.patch.1b3de3422458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570268#discussion_r4260324458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -69,12 +87,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +             structurizr-tooltip.js structurizr-embed.js; do
> +      cp ${ui}/src/js/"$f" static/js/
> +    done
> +    for f in bootstrap-3.3.7.min.css joint-3.6.5.css structurizr-diagram.css \
> +             structurizr-static.css structurizr-static-dark.css; do
> +      cp ${ui}/src/css/"$f" static/css/
> +    done
> +    cp ${ui}/src/static.html static/index.html

How do we want to this list in sync?
