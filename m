From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlinkhub: 0.9.5 -> 0.9.6
Date: Wed, 02 Dec 2026 15:35:58 +0000
Message-ID: <596673.patch.de7d74841104@nixpkgs.nixlore.dev>
In-Reply-To: <596673@nixpkgs.nixlore.dev>
References: <596673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596673/commits/de7d7484110406e9bcce3e10f03a2baf6b3b805d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlinkhub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index 8b109e367a9a..cfbbbe123976 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "openlinkhub";
-  version = "0.9.5";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "jurkovic-nikola";
     repo = "OpenLinkHub";
     tag = finalAttrs.version;
-    hash = "sha256-bs6AMI5RZ0T/Hf0TSNXJlJVc1X6k19Vop7fbu41xJNo=";
+    hash = "sha256-YkjJG2yKiuwYmMNbDbpi8aDPVJYtfVaU9Q8FOJMJ810=";
   };
 
   proxyVendor = true;
