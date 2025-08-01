From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt: init at 0.9.0
Date: Fri, 01 Aug 2025 03:37:34 +0000
Message-ID: <429432.rc2246827631@nixpkgs.nixlore.dev>
In-Reply-To: <429432.patch.7999bd11a9db@nixpkgs.nixlore.dev>
References: <429432@nixpkgs.nixlore.dev> <429432.patch.7999bd11a9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429432#discussion_r2246827631
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt/package.nix b/pkgs/by-name/ba/basalt/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/erikjuhani/basalt";
> +    description = "TUI Application to manage Obsidian notes directly from the terminal";

```suggestion
    description = "TUI Application to manage Obsidian notes directly from the terminal";
    homepage = "https://github.com/erikjuhani/basalt";
    changelog = "https://github.com/erikjuhani/basalt/blob/basalt/${finalAttrs.src.tag}/basalt/CHANGELOG.md";
```
