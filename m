From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-psx: 0-unstable-2026-10-28 -> 0-unstable-2026-11-01
Date: Tue, 10 Nov 2026 03:10:33 +0000
Message-ID: <585884.patch.5da685773bf1@nixpkgs.nixlore.dev>
In-Reply-To: <585884@nixpkgs.nixlore.dev>
References: <585884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585884/commits/5da685773bf187f004e4118b7aaa88e21a3cf725
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
index 383759c49ec6..d8c1879d5ed7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-psx" + lib.optionalString withHw "-hw";
-  version = "0-unstable-2026-10-28";
+  version = "0-unstable-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-psx-libretro";
-    rev = "53246dc2d00f3c00cc56baa1061902da7a6651e4";
-    hash = "sha256-LEfJJBuPRw3oIbNehGKOUtg2qkSsyAmH/XMpfb4EWf8=";
+    rev = "71ee81e77acd49296ecf4a683f5a61568ba80bf9";
+    hash = "sha256-bWwtD3vFFcmPKdHL1l1gLKeBWVPuf7HwkDHoksfb4i8=";
   };
 
   extraBuildInputs = lib.optionals withHw [
