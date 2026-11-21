From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] istioctl: 1.31.3 -> 1.32.0
Date: Sat, 21 Nov 2026 03:39:41 +0000
Message-ID: <591141.patch.31b903415a63@nixpkgs.nixlore.dev>
In-Reply-To: <591141@nixpkgs.nixlore.dev>
References: <591141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591141/commits/31b903415a639afd0278ff458938285f4d06cf21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/istioctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/istioctl/package.nix b/pkgs/by-name/is/istioctl/package.nix
index 156b5e9ecc18..883486709da9 100644
--- a/pkgs/by-name/is/istioctl/package.nix
+++ b/pkgs/by-name/is/istioctl/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "istioctl";
-  version = "1.31.3";
+  version = "1.32.0";
 
   src = fetchFromGitHub {
     owner = "istio";
     repo = "istio";
     rev = finalAttrs.version;
-    hash = "sha256-AqJXMm865HN0CfQJxDvqIxIYODf/gD+9J/sv+PC3PMU=";
+    hash = "sha256-TLvnvxxTAdgfOFO22e+wYrTuJRQrdV0XU7cxOEptFVw=";
   };
-  vendorHash = "sha256-nyVUca0R16hkcZRGWXD+9wy3BdG+NRrq3po8dbDUSrM=";
+  vendorHash = "sha256-ymjF7EKPxIl8H3pL9aYLDYRy67z0CMxsNPqv70pxlpg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
