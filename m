From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 1.2.2-unstable-2026-04-21
Date: Sat, 28 Mar 2026 13:23:27 +0000
Message-ID: <501041.rc3004827675@nixpkgs.nixlore.dev>
In-Reply-To: <501041.patch.a37c00f048c6@nixpkgs.nixlore.dev>
References: <501041@nixpkgs.nixlore.dev> <501041.patch.a37c00f048c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501041#discussion_r3004827675
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    carla
> +  ]
> +  ++ lib.optionals withWine [
> +    glibc_multi
> +    winePackages
> +  ];
> +
> +  patches = [

Are those patches available upstream? Can we fetchpatch instead of copying? Or are they very nix specific?
