From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-nssf: 1.4.5 -> 1.4.6
Date: Sat, 03 Oct 2026 09:53:11 +0000
Message-ID: <569728.patch.9652f1431c02@nixpkgs.nixlore.dev>
In-Reply-To: <569728@nixpkgs.nixlore.dev>
References: <569728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569728/commits/9652f1431c021c027b5cc3ee2ccfe8d3a644d7ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-nssf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-nssf/package.nix b/pkgs/by-name/fr/free5gc-nssf/package.nix
index d8140c39bb02..6b3a03d27dfe 100644
--- a/pkgs/by-name/fr/free5gc-nssf/package.nix
+++ b/pkgs/by-name/fr/free5gc-nssf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-nssf";
-  version = "1.4.5";
+  version = "1.4.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "nssf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qnbpmvqWlK9KLGVYa3fk0+ISG5lg9eswie2zFR+uTKA=";
+    hash = "sha256-VbYLxkhNrjv8xBBeevjJaHwGSnmjDyeIDKo5fnkxaXY=";
   };
 
-  vendorHash = "sha256-/0iGKMuAwE6XJjJl8c1SlVJSO6o+a43fbKhqBEWadco=";
+  vendorHash = "sha256-s7nT7U1pkFFhFCE75rSl+8XGap7y+1nNFFkjBOua1c0=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
