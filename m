From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sun, 08 Feb 2026 03:51:50 +0000
Message-ID: <464258.rc2778460090@nixpkgs.nixlore.dev>
In-Reply-To: <464258.patch.6f33da558e15@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.patch.6f33da558e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2778460090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-printer/package.nix b/pkgs/by-name/ro/rollo-printer/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "1.8.4";
> +
> +  src = fetchurl {
> +    url = "https://rollo-main.b-cdn.net/driver-dl/linux/rollo-cups-driver-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-v61/5HY25cvhVbHF+dXOOGrDfZZzvvicJEy7MKTAG10=";
> +  };
> +
> +  # The configure script requires CUPS as a build input during the buildPhase.

```suggestion
```
