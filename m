From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubefwd: 1.25.16 -> 1.25.17
Date: Fri, 16 Oct 2026 23:09:05 +0000
Message-ID: <575026.patch.755ed2f937f2@nixpkgs.nixlore.dev>
In-Reply-To: <575026@nixpkgs.nixlore.dev>
References: <575026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575026/commits/755ed2f937f2aacb714286f497d895581ee1c353
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubefwd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubefwd/package.nix b/pkgs/by-name/ku/kubefwd/package.nix
index 607e6afa93d9..47ac88cb186d 100644
--- a/pkgs/by-name/ku/kubefwd/package.nix
+++ b/pkgs/by-name/ku/kubefwd/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubefwd";
-  version = "1.25.16";
+  version = "1.25.17";
 
   src = fetchFromGitHub {
     owner = "txn2";
     repo = "kubefwd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+2RdT4SbXc7Ir9ChG+ps11WAMGno4vKOwc9VTXFijHE=";
+    hash = "sha256-grdSN28Xm96K/ZoPS+oyeGpte2sV7XHEYUhHlU+gEW4=";
   };
 
-  vendorHash = "sha256-MIz2pZerUjKjcViEPZQeduzga3d6fYPlWo7dGQ+OdR4=";
+  vendorHash = "sha256-nHmvzXNKLzqSFB27WFsG/Tlz+LhjXfKdxAdw55A6vUc=";
 
   subPackages = [ "cmd/kubefwd" ];
 
