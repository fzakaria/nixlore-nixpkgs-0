From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Mon, 08 Dec 2025 23:54:23 +0000
Message-ID: <467398.rc2600549995@nixpkgs.nixlore.dev>
In-Reply-To: <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r2600549995
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
> @@ -2,6 +2,7 @@
>    lib,
>    pkgs,
>    firefoxPackage,
> +  firefoxModule,

```suggestion
  firefoxModule ? "firefox",
```
Might be nicer so `_module.args.firefoxModule` only has to be defined for librewolf
