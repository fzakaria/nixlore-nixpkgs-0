From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustfmt: init at unstable-2025-10-29
Date: Wed, 29 Oct 2025 16:20:12 +0000
Message-ID: <456764.rc2474147423@nixpkgs.nixlore.dev>
In-Reply-To: <456764.patch.b59b18e022d8@nixpkgs.nixlore.dev>
References: <456764@nixpkgs.nixlore.dev> <456764.patch.b59b18e022d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456764#discussion_r2474147423
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faustfmt/package.nix b/pkgs/by-name/fa/faustfmt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "faustfmt";
> +  version = "unstable-2025-10-29";

```suggestion
  version = "0-unstable-2025-10-29";
```
as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
