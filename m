From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwsafe: 1.23.0 -> 1.25.0
Date: Sat, 16 May 2026 05:32:36 +0000
Message-ID: <520727.patch.be14c7595d7a@nixpkgs.nixlore.dev>
In-Reply-To: <520727@nixpkgs.nixlore.dev>
References: <520727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520727/commits/be14c7595d7a47589caa0bbfcb5fb7b5d703e87e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwsafe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index 1550d70dc40f..5c1898dc097e 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pwsafe";
-  version = "1.23.0"; # do NOT update to 3.x Windows releases
+  version = "1.25.0"; # do NOT update to 3.x Windows releases
 
   src = fetchFromGitHub {
     owner = "pwsafe";
     repo = "pwsafe";
     rev = finalAttrs.version;
-    hash = "sha256-54cwQZi93p32JxxLc2Mql2XbJPvwqA2Rfne5G+5i6eU=";
+    hash = "sha256-ebwrGgZIzWux5lvYeRiBRutZtMqXwDpolsNNoE4jHrk=";
   };
 
   strictDeps = true;
