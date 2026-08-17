From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-modern-catppuccin-mocha-blue: init at 0-unstable-2026-08-10
Date: Mon, 17 Aug 2026 20:02:16 +0000
Message-ID: <551125.rc3798415003@nixpkgs.nixlore.dev>
In-Reply-To: <551125.patch.b64e30ee7487@nixpkgs.nixlore.dev>
References: <551125@nixpkgs.nixlore.dev> <551125.patch.b64e30ee7487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551125#discussion_r3798415003
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "bibata-modern-catppuccin-mocha-blue";
> +  version = "unstable-2026-08-10";

```suggestion
  version = "0-unstable-2026-08-10";
```
