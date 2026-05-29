From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] netboxPlugins.netbox-attachments: set structuredAttrs
Date: Fri, 29 May 2026 16:51:32 +0000
Message-ID: <525645.patch.8cb327218132@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645/commits/8cb32721813223db3819a29dae85136105535706
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
index 9ee7b3642de4..9eeb282dbfba 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
@@ -12,6 +12,7 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-attachments";
   version = "11.2.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
 
