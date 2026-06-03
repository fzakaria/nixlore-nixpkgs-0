From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netbox-attachments: 11.2.1 -> 11.3.1
Date: Wed, 03 Jun 2026 00:52:49 +0000
Message-ID: <527355.patch.450e0254d9e4@nixpkgs.nixlore.dev>
In-Reply-To: <527355@nixpkgs.nixlore.dev>
References: <527355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527355/commits/450e0254d9e411ee6b79196f52ddee6e0c1e9ab6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-attachments/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
index 9eeb282dbfba..38bc6e8e57c0 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
@@ -10,7 +10,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-attachments";
-  version = "11.2.1";
+  version = "11.3.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Kani999";
     repo = "netbox-attachments";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vljF55gYykxHnitYoag9G8PzAxjRe4YpPmu8gGMNMd8=";
+    hash = "sha256-f5QECb1HeuHxYnIEk2ZzNM4NszujzTOAUarNUWKg5kw=";
   };
 
   build-system = [ setuptools ];
