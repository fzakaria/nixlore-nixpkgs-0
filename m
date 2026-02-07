From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serverpod_cli: init at 3.3.1
Date: Sat, 07 Feb 2026 03:48:47 +0000
Message-ID: <487828.rc2776943501@nixpkgs.nixlore.dev>
In-Reply-To: <487828@nixpkgs.nixlore.dev>
References: <487828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487828#discussion_r2776943501
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serverpod-cli/package.nix b/pkgs/by-name/se/serverpod-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  dartEntryPoints = {
> +    "bin/serverpod" = "bin/serverpod_cli.dart";
> +  };
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  nativeBuildInputs = [ yq-go ];

```suggestion
  nativeBuildInputs = [ yq-go ];
 
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
```
