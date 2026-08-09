From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronet-go: 148.0.7778.96-1-unstable-2026-07-12 -> 150.0.7871.63-1
Date: Sun, 09 Aug 2026 05:05:18 +0000
Message-ID: <550267.rc3742698217@nixpkgs.nixlore.dev>
In-Reply-To: <550267.patch.8ea94e1db552@nixpkgs.nixlore.dev>
References: <550267@nixpkgs.nixlore.dev> <550267.patch.8ea94e1db552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550267#discussion_r3742698217
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/cflags.patch b/pkgs/by-name/cr/cronet-go/cflags.patch
> @@ -1,40 +1,55 @@
> [...]
> + # Enable UBSan subset to ensure we always hit `return` statement in non-void
> +@@ -1943,9 +1943,6 @@ config("default_warnings") {
> + 
> +       # TODO(crbug.com/432275627): Fix and re-enable.
> +       "-Wno-uninitialized-const-pointer",
> +-
> +-      # TODO(crbug.com/495753203): Fix and re-enable.
> +-      "-Wno-unused-but-set-global",

I also don't think this is necessary.
