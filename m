From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pegasus-frontend: 2024-11-11 -> 2026-07-18
Date: Fri, 04 Sep 2026 14:30:21 +0000
Message-ID: <559911.patch.e13f77c993f6@nixpkgs.nixlore.dev>
In-Reply-To: <559911@nixpkgs.nixlore.dev>
References: <559911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559911/commits/e13f77c993f6e72c080cccacd9db98935a6063be
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index ba3a2daea15d..5607813dd5a5 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "pegasus-frontend";
-  version = "0-unstable-2024-11-11";
+  version = "0-unstable-2026-07-18";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "pegasus-frontend";
-    rev = "54362976fd4c6260e755178d97e9db51f7a896af";
+    rev = "6b322063a036db60cba5810fda82a3ce38f1e62f";
     fetchSubmodules = true;
-    hash = "sha256-DqtkvDg0oQL9hGB+6rNXe3sDBywvnqy9N31xfyl6nbI=";
+    hash = "sha256-HsOli+iU9DjTrFSjBENiIURCXQcazB9QWrti7VszNvE=";
   };
 
   nativeBuildInputs = [
