From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laigter: init at 1.12.1
Date: Thu, 31 Jul 2025 02:09:41 +0000
Message-ID: <426087.rc2244191954@nixpkgs.nixlore.dev>
In-Reply-To: <426087.patch.3a46a7ad6424@nixpkgs.nixlore.dev>
References: <426087@nixpkgs.nixlore.dev> <426087.patch.3a46a7ad6424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426087#discussion_r2244191954
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/laigter/package.nix b/pkgs/by-name/la/laigter/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    # to override the location.
> +    # Issue: https://github.com/NixOS/nixpkgs/issues/214765
> +    "QT_TOOL.lrelease.binary=${lib.getDev qt6.qttools}/bin/lrelease"
> +  ];
> +
> +  meta = {
> +    description = "Automatic normal map generator for sprites";
> +    changelog = with finalAttrs.src; "${meta.homepage}/releases/tag/${tag}";

```suggestion
    changelog = "https://github.com/azagaya/laigter/releases/tag/v${finalAttrs.version}";
```
