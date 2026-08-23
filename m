From: "Yujonpradhananga" <yujonpradhan123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-cli: 2.0 -> 3.0
Date: Sun, 23 Aug 2026 08:23:02 +0000
Message-ID: <555672.patch.2bc7f735c8db@nixpkgs.nixlore.dev>
In-Reply-To: <555672@nixpkgs.nixlore.dev>
References: <555672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555672/commits/2bc7f735c8db809c6dd50514f45a9c8171d3cbee
X-GitHub-Login: Yujonpradhananga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdf-cli/package.nix b/pkgs/by-name/pd/pdf-cli/package.nix
index 85fc0e7dc6ce..633b4994fcd4 100644
--- a/pkgs/by-name/pd/pdf-cli/package.nix
+++ b/pkgs/by-name/pd/pdf-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pdf-cli";
-  version = "2.0";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "Yujonpradhananga";
     repo = "pdf-cli";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-TvfSauT9UWjQjkzQtepEVyxm/LaiCANmxMtVmjiw8kI=";
+    rev = "v.3.0";
+    hash = "sha256-9LXnRHh1afusg4YmVqZam6efJnrW4Bxx02xbArsGIxM=";
   };
 
   vendorHash = "sha256-LCIv135ywuq494hZbrKdbqkGPSsSlSkVQ9hCE8i7www=";
