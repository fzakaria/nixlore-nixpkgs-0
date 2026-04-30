From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jxscout: 0.9.4 -> 0.9.5
Date: Thu, 30 Apr 2026 03:29:47 +0000
Message-ID: <514938.patch.394f04051949@nixpkgs.nixlore.dev>
In-Reply-To: <514938@nixpkgs.nixlore.dev>
References: <514938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514938/commits/394f04051949684a44cb8547cb420ef3c6e3dad9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jx/jxscout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
index dddfe226d890..9143fb1609bd 100644
--- a/pkgs/by-name/jx/jxscout/package.nix
+++ b/pkgs/by-name/jx/jxscout/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "jxscout";
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "francisconeves97";
     repo = "jxscout";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DvvhcnjBHRHUEW5mWHLa7ufC+7yzYwKKOV79Syk5zME=";
+    hash = "sha256-jAtij9VJFYISXibmes+oO/Hh1MoEThkqfzmBe+z1RqQ=";
   };
 
   subPackages = [ "cmd/jxscout" ];
