From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmylua-ls: init at 0.10.0
Date: Tue, 05 Aug 2025 21:15:34 +0000
Message-ID: <431263.rc2255362090@nixpkgs.nixlore.dev>
In-Reply-To: <431263.r3089751678@nixpkgs.nixlore.dev>
References: <431263@nixpkgs.nixlore.dev> <431263.r3089751678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431263#discussion_r2255362090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmylua_ls/package.nix b/pkgs/by-name/em/emmylua_ls/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  rustPlatform,
> +  versionCheckHook,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "emmylua_ls";
> +

```suggestion
```
nit
