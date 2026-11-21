From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-secrets: unpin pycryptodome
Date: Sat, 21 Nov 2026 03:33:50 +0000
Message-ID: <591140.patch.f6bb8bfa7c10@nixpkgs.nixlore.dev>
In-Reply-To: <591140@nixpkgs.nixlore.dev>
References: <591140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591140/commits/f6bb8bfa7c102911bdbd770a1c2ceb65d4cea36e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
index 5c2bbeea8bda..da22cb16b464 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
@@ -22,6 +22,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "pycryptodome"
+  ];
+
   dependencies = [ pycryptodome ];
 
   nativeCheckInputs = [ netbox ];
