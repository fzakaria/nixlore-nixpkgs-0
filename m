From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenlight-stream: 2.4.2-unstable-2026-11-23 -> 2.4.2-unstable-2026-12-07
Date: Thu, 10 Dec 2026 05:44:39 +0000
Message-ID: <600174.patch.54c0fad0cf48@nixpkgs.nixlore.dev>
In-Reply-To: <600174@nixpkgs.nixlore.dev>
References: <600174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600174/commits/54c0fad0cf481055cbfe6310e8ebbdac0c545d26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenlight-stream/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
index 0429fbdef150..a06414616bae 100644
--- a/pkgs/by-name/gr/greenlight-stream/package.nix
+++ b/pkgs/by-name/gr/greenlight-stream/package.nix
@@ -17,18 +17,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "greenlight-stream";
-  version = "2.4.2-unstable-2026-11-23";
+  version = "2.4.2-unstable-2026-12-07";
 
   src = fetchFromGitHub {
     owner = "unknownskl";
     repo = "greenlight";
-    rev = "ea0f9ec3fbc6657ad1396f40fb5274d0096a90b6";
-    hash = "sha256-bQiQNh7TuyUkfepueGsMjGhwqvREPBUuLAPRt1Apxsk=";
+    rev = "ed35a59dbf3ab600a57da480983bb681f5520ac9";
+    hash = "sha256-LlkPe0PYA7ZIkVrzho/bsy138iGQXP9TkbWfN/jDGyM=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-COARtoHtl0mvBc3xDU3penziE4bpouODcZnogfbF4A8=";
+    hash = "sha256-lRLKd7XV5VzdrlY2R65OdpWkSF9pRdHEriY810kSgI0=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
