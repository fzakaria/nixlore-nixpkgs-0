From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Fri, 01 Aug 2025 08:10:29 +0000
Message-ID: <429389.rc2247280113@nixpkgs.nixlore.dev>
In-Reply-To: <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2247280113
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  python3,
> +  symlinkJoin,
> +  lib,
> +  xorg,
> +  wayland,
> +  pciutils,
> +  libGL,
> +  ...

```suggestion
  libGL,
```

`...` shouldn't be necessary, should only be receiving the relevant args.
