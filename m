From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] seaweedfs: 4.53 -> 4.55
Date: Mon, 23 Nov 2026 13:48:37 +0000
Message-ID: <592132.patch.feac9221c3be@nixpkgs.nixlore.dev>
In-Reply-To: <592132@nixpkgs.nixlore.dev>
References: <592132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592132/commits/feac9221c3be92e8ac177f61bf386db1a269b1f9
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index 630f02b0713d..403ee4c15dd6 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -9,7 +9,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "seaweedfs";
-  version = "4.53";
+  version = "4.55";
 
   src = fetchFromGitHub {
     owner = "seaweedfs";
@@ -22,10 +22,10 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
       popd
     '';
-    hash = "sha256-h/51Wuo8Fn+O4EpXqdYOLkMBQJPjE37Lzz4LJ71mfNw=";
+    hash = "sha256-QCmAIOgyZDS/ABg6A/hqoLiOYPZ88XGSUFD/MGkfr54=";
   };
 
-  vendorHash = "sha256-KhnPbaCGdCV8OmhEZBTiaAPp8DTJyPcuDfAuKzYpa/0=";
+  vendorHash = "sha256-CvNs2nekggw840M3/D6nQhNkpPjnOKZ21GK0HsAequI=";
 
   nativeBuildInputs = [ installShellFiles ];
 
