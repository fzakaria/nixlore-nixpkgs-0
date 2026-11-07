From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jawiki-all-titles-in-ns0: 0-unstable-2026-10-01 -> 0-unstable-2026-11-01
Date: Sat, 07 Nov 2026 07:55:18 +0000
Message-ID: <584325.patch.b4104b81b552@nixpkgs.nixlore.dev>
In-Reply-To: <584325@nixpkgs.nixlore.dev>
References: <584325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584325/commits/b4104b81b55285823da8dd39dbda79832c0d2ff0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
index 3d495cb1b81d..2fa46d000715 100644
--- a/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
+++ b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "jawiki-all-titles-in-ns0";
-  version = "0-unstable-2026-10-01";
+  version = "0-unstable-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "musjj";
     repo = "jawiki-archive";
-    rev = "e5107cea0956047929b677ba5b0be3ea1902f9df";
-    hash = "sha256-eGerzpe26OVYh9JPylqVsfr4yBYQ2yxjhScacEzYJ+E=";
+    rev = "46b954655c368f48435a6bf7ae290d5b0d877c4a";
+    hash = "sha256-YFpZNhndB4nQYs0mNwoYog1b1cGL9LjWUYTiiHQ2ps8=";
   };
 
   installPhase = ''
