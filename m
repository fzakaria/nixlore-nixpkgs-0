From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:32:23 +0000
Message-ID: <442910.rc2549776703@nixpkgs.nixlore.dev>
In-Reply-To: <442910.r3492744322@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.r3492744322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549776703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-toolbox/default.nix b/pkgs/development/python-modules/sphinx-toolbox/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    filelock
> +    html5lib
> +    ruamel-yaml
> +    sphinx-autodoc-typehints
> +    sphinx-jinja2-compat
> +    sphinx-prompt
> +    (sphinx-tabs.overrideAttrs (old: rec {
> +      version = "3.4.6";

Is 3.4.7 really such a problem? Can we just unpin that dependency instead?
