From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: init at 0.10.49
Date: Thu, 14 May 2026 10:56:09 +0000
Message-ID: <519959.rc3240851246@nixpkgs.nixlore.dev>
In-Reply-To: <519959.patch.1d5f26488457@nixpkgs.nixlore.dev>
References: <519959@nixpkgs.nixlore.dev> <519959.patch.1d5f26488457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519959#discussion_r3240851246
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icm/package.nix b/pkgs/by-name/ic/icm/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  nix-update-script,
> +  onnxruntime,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
finalAttrs is preferred over rec
