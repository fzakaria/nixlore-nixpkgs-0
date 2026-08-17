From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiroa: init at 0.3.0
Date: Mon, 17 Aug 2026 19:33:33 +0000
Message-ID: <553373.rc3798239493@nixpkgs.nixlore.dev>
In-Reply-To: <553373.patch.f9e3ec2c5c3a@nixpkgs.nixlore.dev>
References: <553373@nixpkgs.nixlore.dev> <553373.patch.f9e3ec2c5c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553373#discussion_r3798239493
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiroa/package.nix b/pkgs/by-name/sh/shiroa/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      mit
> +      mpl20
> +      ofl
> +      ufl
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      binaryBytecode # WASM files in assets/artifacts
> +      obfuscatedCode # minified JavaScript in assets/artifacts

```suggestion
      obfuscatedCode # minified JavaScript in assets/artifacts
      sourceCode
```
Some of this package is built from regular rust code, right?
