From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.sphinxcontrib-mermaid: init at 1.0.0, python3Packages.apeye: init at 1.4.1, python3Packages.autodocsumm: init at 0.2.14, python3Packages.dict2css: init at 0.3.0.post1, python3Packages.sphinx-jinja2-compat: init at 0.4.1, python3Packages.sphinx-toolbox: init at 4.0.0
Date: Tue, 02 Dec 2025 23:00:27 +0000
Message-ID: <463822.rc2583043593@nixpkgs.nixlore.dev>
In-Reply-To: <463822.patch.0899bab49672@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev> <463822.patch.0899bab49672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822#discussion_r2583043593
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apeye/default.nix b/pkgs/development/python-modules/apeye/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pythonImportsCheck = [ "apeye" ];
> +
> +  meta = {
> +    description = "Handy tools for working with URLs and APIs";
> +    homepage = "https://github.com/domdfcoding/apeye";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = [ ];

should this set ?

> meta.maintainers must be set for new packages.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
