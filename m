From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenlight-stream: 2.4.2-unstable-2026-11-16 -> 2.4.2-unstable-2026-11-23
Date: Mon, 30 Nov 2026 03:33:27 +0000
Message-ID: <595349.patch.d9b9059f9742@nixpkgs.nixlore.dev>
In-Reply-To: <595349@nixpkgs.nixlore.dev>
References: <595349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595349/commits/d9b9059f9742e5bf6049d9cca1e5016abc36e246
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenlight-stream/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
index e4fba60f94cd..0429fbdef150 100644
--- a/pkgs/by-name/gr/greenlight-stream/package.nix
+++ b/pkgs/by-name/gr/greenlight-stream/package.nix
@@ -17,18 +17,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "greenlight-stream";
-  version = "2.4.2-unstable-2026-11-16";
+  version = "2.4.2-unstable-2026-11-23";
 
   src = fetchFromGitHub {
     owner = "unknownskl";
     repo = "greenlight";
-    rev = "baa4072cbe1583e76b6271a82e8eda7d46fcf9b9";
-    hash = "sha256-AkBO5Rw2ZflUJdrgya+OU4nm2s+Vo6FtMmbqy7E3oK0=";
+    rev = "ea0f9ec3fbc6657ad1396f40fb5274d0096a90b6";
+    hash = "sha256-bQiQNh7TuyUkfepueGsMjGhwqvREPBUuLAPRt1Apxsk=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-qEw/0354YjGT6ZHL+a4dGRvSx86CPFry/oIfb3bp7so=";
+    hash = "sha256-COARtoHtl0mvBc3xDU3penziE4bpouODcZnogfbF4A8=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
