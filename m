From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consumo: init at 0.13.0
Date: Fri, 27 Mar 2026 02:33:45 +0000
Message-ID: <501618.rc2998667605@nixpkgs.nixlore.dev>
In-Reply-To: <501618.patch.bae385375472@nixpkgs.nixlore.dev>
References: <501618@nixpkgs.nixlore.dev> <501618.patch.bae385375472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501618#discussion_r2998667605
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/consumo/package.nix b/pkgs/by-name/co/consumo/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "bs4"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    changelog = "https://github.com/gbr-ufs/consumo/blob/${finalAttrs.src.tag}/CHANGELOG>md";

```suggestion
    changelog = "https://github.com/gbr-ufs/consumo/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
