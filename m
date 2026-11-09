From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xeus: 5.2.4 -> 6.1.0
Date: Mon, 09 Nov 2026 03:11:39 +0000
Message-ID: <585241.patch.c58bd7a3f5fb@nixpkgs.nixlore.dev>
In-Reply-To: <585241@nixpkgs.nixlore.dev>
References: <585241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585241/commits/c58bd7a3f5fb1b4acdee8d8b57ebc5bddc1dc643
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeus/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xeus/package.nix b/pkgs/by-name/xe/xeus/package.nix
index 4cd4e3edbed1..093a6e1aa7a7 100644
--- a/pkgs/by-name/xe/xeus/package.nix
+++ b/pkgs/by-name/xe/xeus/package.nix
@@ -7,18 +7,17 @@
   nlohmann_json,
   libuuid,
   nix-update-script,
-  xtl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xeus";
-  version = "5.2.4";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "jupyter-xeus";
     repo = "xeus";
     tag = finalAttrs.version;
-    hash = "sha256-siQzTu2IYHLbZrgLTbHPt8Ek8vLA/wXB0jx7oXC6d7k=";
+    hash = "sha256-ZEvDcQWPCF40wRXYbrzzBgb6JDqAqH3Nt2v4VBgO/8Y=";
   };
 
   nativeBuildInputs = [
