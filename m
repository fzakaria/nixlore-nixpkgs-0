From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sstorytime: 1.0-beta-unstable-2026-09-15 -> 1.0.0-unstable-2026-10-28
Date: Sat, 26 Sep 2026 22:07:39 +0000
Message-ID: <567256.patch.0c7012454ab2@nixpkgs.nixlore.dev>
In-Reply-To: <567256@nixpkgs.nixlore.dev>
References: <567256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567256/commits/0c7012454ab2c985f016242a66af6fd3963a3028
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sstorytime/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
index 2842bea5abf9..987ad8213791 100644
--- a/pkgs/by-name/ss/sstorytime/package.nix
+++ b/pkgs/by-name/ss/sstorytime/package.nix
@@ -12,18 +12,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "sstorytime";
-  version = "1.0-beta-unstable-2026-09-15";
+  version = "1.0.0-unstable-2026-10-28";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "markburgess";
     repo = "SSTorytime";
-    rev = "f56e7b01b098dff89422c15a56414dd8dec80b03";
-    hash = "sha256-2qIbn4OX4bDYIuEx3fP6lVzDFbLFcqLSpZ6Dqf8+hO8=";
+    rev = "4085237715c7b78eed8aeffcc25a64c9658b4aad";
+    hash = "sha256-98F/9jLF6KrF79kk76+Act8lGrBAbk2zEydIuK30Yw4=";
   };
 
-  vendorHash = "sha256-lei5IG02QYSigHmLArlE7huDFVGoVMkw8DTEQeJWFX0=";
+  vendorHash = "sha256-ow/UNzgtqtOfDx4/fa7z5pc7IFqWbEc3O5OfiW+j8kQ=";
 
   nativeBuildInputs = [ makeWrapper ];
 
