From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] simplelogin: init module and package
Date: Sun, 03 May 2026 14:57:43 +0000
Message-ID: <515907.rc3178288634@nixpkgs.nixlore.dev>
In-Reply-To: <515907.patch.58e82715a62f@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev> <515907.patch.58e82715a62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907#discussion_r3178288634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-debugtoolbar-sqlalchemy/default.nix b/pkgs/development/python-modules/flask-debugtoolbar-sqlalchemy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = {
> +    description = "Flask Debug Toolbar panel for SQLAlchemy";
> +    longDescription = ''
> +      Flask Debug Toolbar panel for SQLAlchemy. It adds a database tab to the debug toolbar.
> +    '';
> +    homepage = "https://git.sr.ht/~ihabunek/flask_debugtoolbar_sqlalchemy";
> +    changelog = "https://git.sr.ht/~ihabunek/flask_debugtoolbar_sqlalchemy/tree/${finalAttrs.version}/item/CHANGELOG.md";

```suggestion
    changelog = "https://git.sr.ht/~ihabunek/flask_debugtoolbar_sqlalchemy/tree/${finalAttrs.src.tag}/item/CHANGELOG.md";
```
