From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 12:19:00 +0000
Message-ID: <434823.rc2285078678@nixpkgs.nixlore.dev>
In-Reply-To: <434823.r3132072834@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev> <434823.r3132072834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2285078678
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "RTKLIB explorer";

We need a better description here. Since we're not packaging the "original" RTKLIB, I think the description on https://github.com/rtklibexplorer/RTKLIB is not that helpful ("A version of RTKLIB ...").

The original repo says:

> RTKLIB: An Open Source Program Package for GNSS Positioning

So:

```suggestion
    description = "Open Source Program Package for GNSS Positioning";
```

WDYT?
