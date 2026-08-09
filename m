From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronet-go: 148.0.7778.96-1-unstable-2026-07-12 -> 150.0.7871.63-1
Date: Sun, 09 Aug 2026 05:04:53 +0000
Message-ID: <550267.rc3742697426@nixpkgs.nixlore.dev>
In-Reply-To: <550267.patch.8ea94e1db552@nixpkgs.nixlore.dev>
References: <550267@nixpkgs.nixlore.dev> <550267.patch.8ea94e1db552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550267#discussion_r3742697426
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/cflags.patch b/pkgs/by-name/cr/cronet-go/cflags.patch
> @@ -1,40 +1,55 @@
> [...]
> -     ]
> -   }
> +@@ -1601,7 +1601,7 @@ ubsan_hardening("c_array_bounds") {
> +   # the related warning about "unsafe-buffer-usage-in-static-sized-array",
> +   # since we know that the array bounds sanitizing will catch any out-of-
> +   # bounds accesses.
> +-  cflags = [ "-Wno-unsafe-buffer-usage-in-static-sized-array" ]
> ++  cflags = [ ]

I don't think this is necessary anymore (maybe clang has gained the flag).
