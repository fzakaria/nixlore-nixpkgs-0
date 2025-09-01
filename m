From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perf: remove libbfd input
Date: Mon, 01 Sep 2025 15:11:07 +0000
Message-ID: <439229.patch.a972ce86be5b@nixpkgs.nixlore.dev>
In-Reply-To: <439229@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229/commits/a972ce86be5b2a8203306eb40f19460bb09ca319
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused since upstream commit dd317df07207 ("perf build: Make binutil
libraries opt in").

Closes: https://github.com/NixOS/nixpkgs/issues/436678
---
 pkgs/by-name/pe/perf/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
index 5dfcad3dd75b..8d48a881047e 100644
--- a/pkgs/by-name/pe/perf/package.nix
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -20,7 +20,6 @@
   binutils-unwrapped,
   libiberty,
   audit,
-  libbfd,
   libopcodes,
   libpfm,
   libtraceevent,
@@ -120,7 +119,6 @@ stdenv.mkDerivation {
     numactl
     python3
     babeltrace
-    libbfd
     libopcodes
     libpfm
     python3.pkgs.setuptools
