From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infracost: 0.10.47 -> 0.10.50
Date: Wed, 18 Nov 2026 23:41:08 +0000
Message-ID: <590157.patch.adda1298a3da@nixpkgs.nixlore.dev>
In-Reply-To: <590157@nixpkgs.nixlore.dev>
References: <590157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590157/commits/adda1298a3da2213f29251516cfa15b667003e6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infracost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/infracost/package.nix b/pkgs/by-name/in/infracost/package.nix
index c70f85935bca..79849628e72b 100644
--- a/pkgs/by-name/in/infracost/package.nix
+++ b/pkgs/by-name/in/infracost/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "infracost";
-  version = "0.10.47";
+  version = "0.10.50";
 
   src = fetchFromGitHub {
     owner = "infracost";
     rev = "v${finalAttrs.version}";
     repo = "infracost";
-    sha256 = "sha256-qtUzAVu+sxe0/edHA64ru+SkOIWVxClwbN+AOdoZeic=";
+    sha256 = "sha256-6uvs3nqKiRdO0dcSFnE7mT2z0Pt3cZg794vjTZX45cI=";
   };
-  vendorHash = "sha256-HGm59prvLzPmjjLMTto8ziPb7I8jbOPoGzeRCUi+A2w=";
+  vendorHash = "sha256-cLj/m0jdfObgzt0um/AFrlIr3g41l41HNX8ABexAAqE=";
 
   ldflags = [
     "-s"
