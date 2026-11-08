From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashd: 0.3.1 -> 0.4.0
Date: Sun, 08 Nov 2026 12:57:00 +0000
Message-ID: <584937.patch.8d18525f43e6@nixpkgs.nixlore.dev>
In-Reply-To: <584937@nixpkgs.nixlore.dev>
References: <584937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584937/commits/8d18525f43e6df0c99fce3212c3144f57784534f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bashd/package.nix b/pkgs/by-name/ba/bashd/package.nix
index fb743da8c811..0fe60f54aa37 100644
--- a/pkgs/by-name/ba/bashd/package.nix
+++ b/pkgs/by-name/ba/bashd/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "bashd";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "matkrin";
     repo = "bashd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pnN5K4fxnxmsYJDw3ieHgmqpxzUDuWnmttwio3q/UPs=";
+    hash = "sha256-6tFdXqypggXG7E3oJWQBCTmO+Ne+NBUj0lbG0k+Hoa8=";
   };
 
   vendorHash = "sha256-B4szacVckxUeF0xndHX3T6FnGTF0BkGo9k8uZUWURVM=";
