From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.bsnes-mercury: 0-unstable-2026-07-26 -> 0-unstable-2026-08-23
Date: Tue, 01 Sep 2026 18:15:12 +0000
Message-ID: <558876.patch.71915db4cb7b@nixpkgs.nixlore.dev>
In-Reply-To: <558876@nixpkgs.nixlore.dev>
References: <558876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558876/commits/71915db4cb7bf2878a77ff26987a009d93b8ecff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix b/pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix
index 4b942a59b238..2c310b79a23e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bsnes-mercury.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "bsnes-mercury-${withProfile}";
-  version = "0-unstable-2026-07-26";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bsnes-mercury";
-    rev = "d83bf7ab607e09131731b3a81825f986f91c1f84";
-    hash = "sha256-VIjB3h8BKlq7Xx3xchgoKp1UxGuVXk7Ylix+hfiRR7A=";
+    rev = "ea22363fb0c1ebe92e7a70cdf55e9bb43f9207be";
+    hash = "sha256-3b0EKkoq5NWbHQbltb6RvMJ7cfdPSTm1GcLPjl139hs=";
   };
 
   makefile = "Makefile";
