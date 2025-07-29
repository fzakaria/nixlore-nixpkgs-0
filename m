From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jqfmt: 0-unstable-2024-08-15 -> 0-unstable-2025-07-28
Date: Tue, 29 Jul 2025 14:44:46 +0000
Message-ID: <429375.patch.f0bf50c97687@nixpkgs.nixlore.dev>
In-Reply-To: <429375@nixpkgs.nixlore.dev>
References: <429375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429375/commits/f0bf50c97687c333d48c11ee0b5cdc952d57b8cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jqfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jq/jqfmt/package.nix b/pkgs/by-name/jq/jqfmt/package.nix
index 066b72db67c3..2b061f39d9d1 100644
--- a/pkgs/by-name/jq/jqfmt/package.nix
+++ b/pkgs/by-name/jq/jqfmt/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "jqfmt";
-  version = "0-unstable-2024-08-15";
+  version = "0-unstable-2025-07-28";
 
   src = fetchFromGitHub {
     owner = "noperator";
     repo = "jqfmt";
-    rev = "8fc6f864c295e6bd6b08f36f503b3d809270da61";
-    hash = "sha256-tvFp1SJeosJdCHs3c+vceBfacypJc/aFYSj55mBfkB8=";
+    rev = "74b59e03caff3ac5a8c061088d2c228a5c27b171";
+    hash = "sha256-3PYIyjZm265atBAfuj5aHmWoAv4H29I7gN4/rjl1d0o=";
   };
 
   vendorHash = "sha256-avpZSgQKFZxLmYGj+2Gi+wSDHnAgF0/hyp4HtoQ0ZCo=";
