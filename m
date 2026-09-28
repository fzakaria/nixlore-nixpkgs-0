From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencpn: 5.14.0 -> 5.14.2
Date: Mon, 28 Sep 2026 07:53:32 +0000
Message-ID: <567766.patch.f564a709a15b@nixpkgs.nixlore.dev>
In-Reply-To: <567766@nixpkgs.nixlore.dev>
References: <567766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567766/commits/f564a709a15b44bfbe1710b9492e49cd8398627b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencpn/package.nix b/pkgs/by-name/op/opencpn/package.nix
index 01ef58696d84..e00c17296a19 100644
--- a/pkgs/by-name/op/opencpn/package.nix
+++ b/pkgs/by-name/op/opencpn/package.nix
@@ -50,13 +50,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencpn";
-  version = "5.14.0";
+  version = "5.14.2";
 
   src = fetchFromGitHub {
     owner = "OpenCPN";
     repo = "OpenCPN";
     rev = "Release_${finalAttrs.version}";
-    hash = "sha256-2yCVv1wRkmRJ2FBwg1CJ9xkXUPx0TPSkRHiNZXaMJZQ=";
+    hash = "sha256-FyWrh6bwNjZVmRGenTMVcS1GBZ/aG3tQN32zPn/Qhvs=";
   };
 
   patches = [
