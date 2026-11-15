From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scim2-cli: init at 0.2.3
Date: Sun, 15 Nov 2026 18:10:40 +0000
Message-ID: <531479.rc4579558609@nixpkgs.nixlore.dev>
In-Reply-To: <531479.patch.25d494aaa8f5@nixpkgs.nixlore.dev>
References: <531479@nixpkgs.nixlore.dev> <531479.patch.25d494aaa8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531479#discussion_r4579558609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-click-rst-to-ansi-formatter/default.nix b/pkgs/development/python-modules/sphinx-click-rst-to-ansi-formatter/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pythonImportsCheck = [
> +    "sphinx_click.rst_to_ansi_formatter"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "";

```suggestion
    description = "Convert reST formatted click help text to ANSI colored terminal text";
```
