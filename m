From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fabric-servers: init at 1.14-1.21.8
Date: Fri, 15 Aug 2025 03:36:04 +0000
Message-ID: <432803.rc2278156927@nixpkgs.nixlore.dev>
In-Reply-To: <432803.patch.c025c781fec9@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev> <432803.patch.c025c781fec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803#discussion_r2278156927
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  jre,
> +  udev,
> +
> +  version,
> +  url,
> +  hash,
> +  ...

Package definitions that are callPackage'd should not take rest parameters due to their slightly ✨ magical ✨ nature. Leaving it out works just fine.

```suggestion
```
