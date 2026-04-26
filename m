From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: 2.24.4 -> 2.26.0
Date: Sun, 26 Apr 2026 15:04:09 +0000
Message-ID: <513713.rc3143673776@nixpkgs.nixlore.dev>
In-Reply-To: <513713.patch.1f9b96afaa22@nixpkgs.nixlore.dev>
References: <513713@nixpkgs.nixlore.dev> <513713.patch.1f9b96afaa22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513713#discussion_r3143673776
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lilypond/package.nix b/pkgs/by-name/li/lilypond/package.nix
> @@ -79,17 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (fetchpatch2 {
> -      name = "fix-clang-21-build.patch";
> -      url = "https://cgit.freebsd.org/ports/plain/print/lilypond/files/patch-lily_include_smobs.hh?id=58bab68c706086774b17dcacc61c8fd37ecc8a15";
> -      extraPrefix = ""; # adds old/new prefixes to process properly in patchPhase
> -      hash = "sha256-nT8+nYU+m6lLTvHEvSIpG/yAwy1Omb6+4Z+NGwEVE4Q=";
> -    })
> -  ];
> +  patches = [ ];

```suggestion
```
