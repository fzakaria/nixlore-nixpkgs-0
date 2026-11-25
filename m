From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocm: 1.0.17 -> 1.0.18
Date: Wed, 25 Nov 2026 19:49:37 +0000
Message-ID: <593252.patch.808e9af093d4@nixpkgs.nixlore.dev>
In-Reply-To: <593252@nixpkgs.nixlore.dev>
References: <593252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593252/commits/808e9af093d40433da91cd4974064e705268168d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocm/package.nix b/pkgs/by-name/oc/ocm/package.nix
index b9f9600eb459..b43030c86e89 100644
--- a/pkgs/by-name/oc/ocm/package.nix
+++ b/pkgs/by-name/oc/ocm/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ocm";
-  version = "1.0.17";
+  version = "1.0.18";
 
   src = fetchFromGitHub {
     owner = "openshift-online";
     repo = "ocm-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-x/r6cdz2bdSwyO/ecUeHtdtXQUaXmpTUkAHIhIRAPlA=";
+    sha256 = "sha256-sa7QgxDtWP/wS1FAgXeh1YSOFTjRcFlgcaCp6P248yY=";
   };
 
-  vendorHash = "sha256-l/9Baqskn5dnlT5Kdo+GCTKkaRQ55iIf3eCTPgR4foE=";
+  vendorHash = "sha256-+1AlpNaH8z7rHJEbdVz+HrVi+FHZEsE+yncJiWxzufY=";
 
   # Strip the final binary.
   ldflags = [
