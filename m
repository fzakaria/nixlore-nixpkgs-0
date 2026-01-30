From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screen: split man & info outputs
Date: Fri, 30 Jan 2026 13:36:28 +0000
Message-ID: <485327.patch.d11b5674d6ca@nixpkgs.nixlore.dev>
In-Reply-To: <485327@nixpkgs.nixlore.dev>
References: <485327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485327/commits/d11b5674d6ca3d6fa0061ee87b07302e394b1541
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index 07f832fccccb..8d77c5e6eac8 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -64,6 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     pam
   ];
 
+  outputs = [
+    "out"
+    "info"
+    "man"
+  ];
+
   meta = {
     homepage = "https://www.gnu.org/software/screen/";
     description = "Window manager that multiplexes a physical terminal";
