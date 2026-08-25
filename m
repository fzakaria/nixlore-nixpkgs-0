From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brewtarget: 5.1.1 -> 5.1.2
Date: Tue, 25 Aug 2026 19:32:10 +0000
Message-ID: <556500.patch.5645e9d1bef4@nixpkgs.nixlore.dev>
In-Reply-To: <556500@nixpkgs.nixlore.dev>
References: <556500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556500/commits/5645e9d1bef4ee9a16bb9952c310907ed168d280
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brewtarget/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brewtarget/package.nix b/pkgs/by-name/br/brewtarget/package.nix
index cffed27593d7..220fd0663ff5 100644
--- a/pkgs/by-name/br/brewtarget/package.nix
+++ b/pkgs/by-name/br/brewtarget/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "brewtarget";
-  version = "5.1.1";
+  version = "5.1.2";
 
   src = fetchFromGitHub {
     owner = "Brewtarget";
     repo = "brewtarget";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1baUFgw3L+q2Ig/xvakP14mzk3Uop+NZy53YHhJLkR8=";
+    hash = "sha256-EYQhZLNkhFbmaL7MiUUCya9w0OO5oOQY2V1t3YqzDxY=";
     fetchSubmodules = true;
   };
 
