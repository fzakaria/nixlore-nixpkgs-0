From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero-mcp-server: init at 0.6.2
Date: Mon, 06 Apr 2026 03:34:34 +0000
Message-ID: <501295.rc3037814589@nixpkgs.nixlore.dev>
In-Reply-To: <501295.patch.e51ea6e37716@nixpkgs.nixlore.dev>
References: <501295@nixpkgs.nixlore.dev> <501295.patch.e51ea6e37716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501295#discussion_r3037814589
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-mcp-server/package.nix b/pkgs/by-name/zo/zotero-mcp-server/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    unidecode
> +  ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/zotero-mcp";
```
