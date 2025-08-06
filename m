From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sbom: init at 0.10.0
Date: Wed, 06 Aug 2025 16:18:40 +0000
Message-ID: <431441.rc2257687338@nixpkgs.nixlore.dev>
In-Reply-To: <431441.patch.b5c03f5e5906@nixpkgs.nixlore.dev>
References: <431441@nixpkgs.nixlore.dev> <431441.patch.b5c03f5e5906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431441#discussion_r2257687338
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-sbom/package.nix b/pkgs/by-name/ca/cargo-sbom/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    tag = "cargo-sbom-v${finalAttrs.version}";
> +    hash = "sha256-U11tUXhUD0RjnTuTSmQwBD7OSsYXBfeofDfURDwbGrc=";
> +  };
> +
> +  cargoHash = "sha256-a0tGBTCLvYUObFeZwSxEqRPpMkEZdsO4kHnExUMrNWk=";
> +
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = [ "HOME" ];

btw, you don't need this line, the check still works as is
```suggestion

```
