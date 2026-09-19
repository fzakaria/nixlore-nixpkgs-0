From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abpoa: 1.5.7 -> 1.5.7.1
Date: Sat, 19 Sep 2026 08:20:52 +0000
Message-ID: <564828.patch.36f226397ba2@nixpkgs.nixlore.dev>
In-Reply-To: <564828@nixpkgs.nixlore.dev>
References: <564828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564828/commits/36f226397ba22896501e8bfab098c2c682802ab4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abpoa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abpoa/package.nix b/pkgs/by-name/ab/abpoa/package.nix
index 959d044fdbed..661ec8fbd990 100644
--- a/pkgs/by-name/ab/abpoa/package.nix
+++ b/pkgs/by-name/ab/abpoa/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "${lib.optionalString enablePython "py"}abpoa";
-  version = "1.5.7";
+  version = "1.5.7.1";
 
   src = fetchFromGitHub {
     owner = "yangao07";
     repo = "abPOA";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eKF1BVni8E8TAaWJme33IeOqUhmvyUNPdTPCRWd0L80=";
+    hash = "sha256-MERB/TdzDOFESL1W8V32hXII7SybZZc9zhsuMXRkE4Q=";
   };
 
   patches = [ ./simd-arch.patch ];
