From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrc: init at 0.9.0
Date: Thu, 13 Aug 2026 17:48:48 +0000
Message-ID: <551886.rc3777764274@nixpkgs.nixlore.dev>
In-Reply-To: <551886.patch.f6acec258c77@nixpkgs.nixlore.dev>
References: <551886@nixpkgs.nixlore.dev> <551886.patch.f6acec258c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551886#discussion_r3777764274
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrc/package.nix b/pkgs/by-name/qr/qrc/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "qrc";
> +  version = "0.9.0";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
This is the default set by `buildGoModule`.
