From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-attachments: 11.2.3 -> 12.0.0
Date: Sun, 27 Sep 2026 10:25:38 +0000
Message-ID: <567425.patch.965762a6cc29@nixpkgs.nixlore.dev>
In-Reply-To: <567425@nixpkgs.nixlore.dev>
References: <567425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567425/commits/965762a6cc291e17a0773a71d0b4399a2619041c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
index eff058bf72cc..bf16492b7369 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-attachments";
-  version = "11.2.3";
+  version = "12.0.0";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Kani999";
     repo = "netbox-attachments";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zuRwUKYywiyIm7qvOUmbxYfct+ZR+GmaQ4oxf3gMVY4=";
+    hash = "sha256-hZkNrj9KFJ0hdvi9THqhuxkepKFd6sjLDAm790K3GFU=";
   };
 
   build-system = [ setuptools ];
