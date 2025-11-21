From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 17:52:38 +0000
Message-ID: <442910.rc2550544537@nixpkgs.nixlore.dev>
In-Reply-To: <442910.rc2549776703@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.rc2549776703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2550544537
X-GitHub-Login: provokateurin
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

Apparently yes: https://github.com/sphinx-toolbox/sphinx-toolbox/commit/83329d5272ac5c300982584c4076ec522bfaa414
