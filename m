From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.sphinxcontrib-mermaid: init at 1.0.0, python3Packages.apeye: init at 1.4.1, python3Packages.autodocsumm: init at 0.2.14, python3Packages.dict2css: init at 0.3.0.post1, python3Packages.sphinx-jinja2-compat: init at 0.4.1, python3Packages.sphinx-toolbox: init at 4.0.0
Date: Sat, 22 Nov 2025 09:06:33 +0000
Message-ID: <463822.rc2552679374@nixpkgs.nixlore.dev>
In-Reply-To: <463822.rc2550605797@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev> <463822.rc2550605797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822#discussion_r2552679374
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix b/pkgs/development/python-modules/sphinx-jinja2-compat/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    whey
> +    whey-pth
> +  ];
> +
> +  dependencies = [
> +    jinja2
> +    markupsafe
> +    (standard-imghdr.overrideAttrs (old: rec {

I adjusted this, but it still fails to eval. What do I have to change to make it work?
