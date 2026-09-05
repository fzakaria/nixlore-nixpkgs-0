From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sstorytime: 1.0-beta-unstable-2026-08-20 -> 1.0-beta-unstable-2026-09-15
Date: Sat, 05 Sep 2026 16:50:10 +0000
Message-ID: <560257.patch.edc8ee256918@nixpkgs.nixlore.dev>
In-Reply-To: <560257@nixpkgs.nixlore.dev>
References: <560257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560257/commits/edc8ee256918d873e759511c88d79204efdb2588
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sstorytime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
index daa8c3639f0e..2842bea5abf9 100644
--- a/pkgs/by-name/ss/sstorytime/package.nix
+++ b/pkgs/by-name/ss/sstorytime/package.nix
@@ -12,15 +12,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "sstorytime";
-  version = "1.0-beta-unstable-2026-08-20";
+  version = "1.0-beta-unstable-2026-09-15";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "markburgess";
     repo = "SSTorytime";
-    rev = "a9b34d5197cb0a9fb586bc4722eb8153dffaf044";
-    hash = "sha256-NYMIxUlx5jf2weTdMxziMhZ7dMxPc5L330wRFzhDmFw=";
+    rev = "f56e7b01b098dff89422c15a56414dd8dec80b03";
+    hash = "sha256-2qIbn4OX4bDYIuEx3fP6lVzDFbLFcqLSpZ6Dqf8+hO8=";
   };
 
   vendorHash = "sha256-lei5IG02QYSigHmLArlE7huDFVGoVMkw8DTEQeJWFX0=";
