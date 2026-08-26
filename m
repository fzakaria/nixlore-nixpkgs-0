From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Wed, 26 Aug 2026 03:01:13 +0000
Message-ID: <556081.rc3859297238@nixpkgs.nixlore.dev>
In-Reply-To: <556081.patch.384c0cdf1093@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.patch.384c0cdf1093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3859297238
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apcpp/package.nix b/pkgs/by-name/ap/apcpp/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pkgs,
> +  cmake,
> +  jsoncpp,
> +  zlib,
> +}:
> +stdenv.mkDerivation {
> +  name = "APCpp";
> +  version = "2026-08-14";

```suggestion
  version = "0-unstable-2026-08-14";
```
