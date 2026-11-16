From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] meowlnir: 26.09 -> 26.11
Date: Mon, 16 Nov 2026 20:40:17 +0000
Message-ID: <589164.patch.65f1fdcf9f61@nixpkgs.nixlore.dev>
In-Reply-To: <589164@nixpkgs.nixlore.dev>
References: <589164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589164/commits/65f1fdcf9f618994f292d22af2f066c610de56f2
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meowlnir/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/meowlnir/package.nix b/pkgs/by-name/me/meowlnir/package.nix
index d2ecf26ebc1b..af178d4dc523 100644
--- a/pkgs/by-name/me/meowlnir/package.nix
+++ b/pkgs/by-name/me/meowlnir/package.nix
@@ -9,19 +9,19 @@
 
 buildGoModule rec {
   pname = "meowlnir";
-  version = "26.09";
-  tag = "v0.2609.0";
+  version = "26.11";
+  tag = "v0.2611.0";
 
   src = fetchFromGitHub {
     owner = "maunium";
     repo = "meowlnir";
     inherit tag;
-    hash = "sha256-UM1ArJqV5TFm2XM2htDzbSCQnpAhoHe0ybsmb1oP5NY=";
+    hash = "sha256-HOh2+ZXR8289XZdydQtD4UjOHvJ5RsEsrbThu7tfwg0=";
   };
 
   buildInputs = [ olm ];
 
-  vendorHash = "sha256-0DZTXfwG+UXXQtD3kzEYCgKmiK8U4b6GNdrEZ+nY/LU=";
+  vendorHash = "sha256-imBB+KPifHq8KEmJ6zfMsJKadm/XV47scKS97XYphBc=";
 
   doCheck = true;
   doInstallCheck = true;
