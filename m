From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: 3.3.14 -> 3.3.17
Date: Tue, 01 Dec 2026 18:22:41 +0000
Message-ID: <596212.patch.331ac5453c7a@nixpkgs.nixlore.dev>
In-Reply-To: <596212@nixpkgs.nixlore.dev>
References: <596212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596212/commits/331ac5453c7adae4c952a1b0ce30f7e87d4da8e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index 94fb0904db1d..a38566fbe0c2 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reqable";
-  version = "3.3.14";
+  version = "3.3.17";
 
   src = fetchurl {
     url = "https://github.com/reqable/reqable-app/releases/download/${finalAttrs.version}/reqable-app-linux-x86_64.deb";
-    hash = "sha256-OoTgywwxjXojXXd+nCPEi60EolZB9etizCCT1fH7+vs=";
+    hash = "sha256-XXoR7/LEqL4t4CxldDqNiQAXRXL/rXiwptRJ504t4Iw=";
   };
 
   nativeBuildInputs = [
