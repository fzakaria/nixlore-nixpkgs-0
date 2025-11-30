From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-needsreboot: init at 0.2.2
Date: Sun, 30 Nov 2025 23:22:59 +0000
Message-ID: <466639.rc2575160594@nixpkgs.nixlore.dev>
In-Reply-To: <466639.r3522665578@nixpkgs.nixlore.dev>
References: <466639@nixpkgs.nixlore.dev> <466639.r3522665578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466639#discussion_r2575160594
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-needsreboot/package.nix b/pkgs/by-name/ni/nixos-needsreboot/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "nixos-needsreboot";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-0KnDDF+K6C3Pj/b/o30lTRNUxDq4SwZU1K17zsrrOT4=";
> +  };
> +
> +  cargoHash = "sha256-KiYDU9FRRy/xsnz8KI5eDsySifDJAEc7MieArCUC7FI=";
> +
> +  versionCheckHook = true;

```suggestion
  versionCheckHook = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
```
