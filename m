From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vals: 0.51.1 -> 0.52.0
Date: Wed, 02 Dec 2026 12:53:43 +0000
Message-ID: <596592.patch.f61ba59c9d59@nixpkgs.nixlore.dev>
In-Reply-To: <596592@nixpkgs.nixlore.dev>
References: <596592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596592/commits/f61ba59c9d59bf7bba03c38529c4d6fcdb74e677
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vals/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vals/package.nix b/pkgs/by-name/va/vals/package.nix
index 606e8345d8c5..ce415036db0e 100644
--- a/pkgs/by-name/va/vals/package.nix
+++ b/pkgs/by-name/va/vals/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vals";
-  version = "0.51.1";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "helmfile";
     repo = "vals";
-    sha256 = "sha256-zfEpVW6Jcl2OoTtCg7dTQmWSiusrYSW90ANJ9M5HIwo=";
+    sha256 = "sha256-oFo6i7SH51dJP5pWIzSK3kqzk2S4MSUIvPVDUoq+pZU=";
   };
 
-  vendorHash = "sha256-LMUmT2rAI6nGmWqJ9dVpcmKXEKD+fhBK2x4X7xZgsN0=";
+  vendorHash = "sha256-ZHLBxNVRS0Bw/deVXf6E5p11uLN83hprk6ysETKffhc=";
 
   proxyVendor = true;
 
