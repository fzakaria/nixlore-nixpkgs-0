From: "Kate" <kate@tempergate.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] far2l: _2.9.0-unstable-2026-09-27 -> 2.9.1-unstable-2026-10-10
Date: Tue, 13 Oct 2026 19:39:48 +0000
Message-ID: <573736.patch.abe020142fb6@nixpkgs.nixlore.dev>
In-Reply-To: <573736@nixpkgs.nixlore.dev>
References: <573736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573736/commits/abe020142fb6561bda93aa930a4e3fecb6a4877c
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 284aac2296f0..7f4c3714fa32 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -46,13 +46,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "far2l";
-  version = "_2.9.0-unstable-2026-09-27";
+  version = "2.9.1-unstable-2026-10-10";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
-    rev = "c12197bceb57b645dcbac99af6c51be815cb756b";
-    hash = "sha256-AzwG4w++mu/5XeURQ86xu6HfXpFlc5VuK9CbMx6kPBU=";
+    rev = "5ec2011794fa0c781e6dde92c84c77b5ae02b25b";
+    hash = "sha256-nBcZNIRMKWxMaTPVdXF08KpNPCh/VbgmD2Q4e0rGqCw=";
   };
 
   nativeBuildInputs = [
