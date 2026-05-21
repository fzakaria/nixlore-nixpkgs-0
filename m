From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.1.0
Date: Thu, 21 May 2026 00:48:38 +0000
Message-ID: <522416.rc3277971811@nixpkgs.nixlore.dev>
In-Reply-To: <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
References: <522416@nixpkgs.nixlore.dev> <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522416#discussion_r3277971811
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An open source Minecraft launcher designed by SJTU Minecraft Club";
> +    homepage = "https://mc.sjtu.cn/sjmcl";
> +    changelog = "https://github.com/UNIkeEN/SJMCL/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/UNIkeEN/SJMCL/releases/tag/${finalAttrs.src.tag}";
```

(nit)
