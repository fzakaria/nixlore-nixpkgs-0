From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashd: 0.2.3 -> 0.3.1
Date: Tue, 27 Oct 2026 19:28:19 +0000
Message-ID: <579759.patch.771b4841c04c@nixpkgs.nixlore.dev>
In-Reply-To: <579759@nixpkgs.nixlore.dev>
References: <579759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579759/commits/771b4841c04c4ab9550d2bb8ed9433d36b580ecb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bashd/package.nix b/pkgs/by-name/ba/bashd/package.nix
index 26c25680b589..fb743da8c811 100644
--- a/pkgs/by-name/ba/bashd/package.nix
+++ b/pkgs/by-name/ba/bashd/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "bashd";
-  version = "0.2.3";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "matkrin";
     repo = "bashd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KTfoOEdgPWVe/1HQnBsTOzhZDK1DP5NRiJewTh+DGmg=";
+    hash = "sha256-pnN5K4fxnxmsYJDw3ieHgmqpxzUDuWnmttwio3q/UPs=";
   };
 
   vendorHash = "sha256-B4szacVckxUeF0xndHX3T6FnGTF0BkGo9k8uZUWURVM=";
