From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libremines: 3.0.1 -> 3.1.0
Date: Thu, 12 Nov 2026 23:55:47 +0000
Message-ID: <587430.patch.f3d487579bee@nixpkgs.nixlore.dev>
In-Reply-To: <587430@nixpkgs.nixlore.dev>
References: <587430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587430/commits/f3d487579bee0576b1dc92e42adb7ae09bbcea2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libremines/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libremines/package.nix b/pkgs/by-name/li/libremines/package.nix
index 859e7ddc18cf..9e6e95c4173c 100644
--- a/pkgs/by-name/li/libremines/package.nix
+++ b/pkgs/by-name/li/libremines/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libremines";
-  version = "3.0.1";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "Bollos00";
     repo = "libremines";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P+lNc8a0eXRerjw1pDjE+j00A/CxeMHhkG2MAn6eYro=";
+    hash = "sha256-12Vfk3NugDfmq3PIVU1arU92QRYurbIxa1f/LqsqAGk=";
   };
 
   nativeBuildInputs = [
