From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syswatch: 0.14.6 -> 0.14.7
Date: Wed, 09 Dec 2026 07:45:55 +0000
Message-ID: <599727.patch.9cf9dcdb2e47@nixpkgs.nixlore.dev>
In-Reply-To: <599727@nixpkgs.nixlore.dev>
References: <599727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599727/commits/9cf9dcdb2e4709cfa50aaab4b8f68f711952f467
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syswatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syswatch/package.nix b/pkgs/by-name/sy/syswatch/package.nix
index 54940cd45430..8515a80e2316 100644
--- a/pkgs/by-name/sy/syswatch/package.nix
+++ b/pkgs/by-name/sy/syswatch/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syswatch";
-  version = "0.14.6";
+  version = "0.14.7";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "syswatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IFXcRbw0eMGcbO817WEXpSN3ta9snPgysKhBb92WTmA=";
+    hash = "sha256-d+ot8Y/6WGxAaYWYPPnwK6JEJZPTZyHg2ug9cFqHKEk=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-GQMSrKKIDzfXmdzJ/PokOJIhD2lcubxN78WbQ32PGqE=";
+  cargoHash = "sha256-S9H1YXjx4ntH7puF31IhxKkg7XDuSBcOLlnqWJTzxic=";
 
   nativeBuildInputs = [ pkg-config ];
 
