From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.1.0
Date: Sat, 23 May 2026 13:11:28 +0000
Message-ID: <522416.rc3292821951@nixpkgs.nixlore.dev>
In-Reply-To: <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
References: <522416@nixpkgs.nixlore.dev> <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522416#discussion_r3292821951
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    webkitgtk_4_1
> +  ];
> +
> +  meta = {
> +    description = "An open source Minecraft launcher designed by SJTU Minecraft Club";

```suggestion
    description = "Open source Minecraft launcher designed by SJTU Minecraft Club";
```

https://github.com/NixOS/nixpkgs/blob/51aa5a0f8fcf8bfce8bc34501553116e3d39a4ea/pkgs/README.md?plain=1#L488-L496
