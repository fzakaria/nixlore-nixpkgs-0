From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlinkhub: 0.9.4 -> 0.9.5
Date: Sun, 22 Nov 2026 19:53:40 +0000
Message-ID: <591825.patch.5703bc719f46@nixpkgs.nixlore.dev>
In-Reply-To: <591825@nixpkgs.nixlore.dev>
References: <591825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591825/commits/5703bc719f466dea5829c0333bd94be2ff97dd3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlinkhub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index 61655145d8c1..8b109e367a9a 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "openlinkhub";
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "jurkovic-nikola";
     repo = "OpenLinkHub";
     tag = finalAttrs.version;
-    hash = "sha256-nhuWsTm1tfIHoz6zd2FiDtqdWjrp08LV3iTAl2X6dbs=";
+    hash = "sha256-bs6AMI5RZ0T/Hf0TSNXJlJVc1X6k19Vop7fbu41xJNo=";
   };
 
   proxyVendor = true;
