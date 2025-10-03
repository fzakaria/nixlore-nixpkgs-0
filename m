From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.elijah-potter.harper: init at 0.61.0
Date: Fri, 03 Oct 2025 11:25:41 +0000
Message-ID: <439925.rc2401580356@nixpkgs.nixlore.dev>
In-Reply-To: <439925.patch.116ed8c489a2@nixpkgs.nixlore.dev>
References: <439925@nixpkgs.nixlore.dev> <439925.patch.116ed8c489a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439925#discussion_r2401580356
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    moreutils
> +  ];
> +
> +  postInstall = ''
> +    cd "$out/$installPrefix"
> +    jq '.contributes.configuration.properties."harper.path".default = "${harper}/bin/harper-ls"' package.json | sponge package.json
> +  '';
> +  passthru.updateScript = vscode-extension-update-script { };

```suggestion
```
this is default
