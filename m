From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghr: 0.18.5 -> 0.18.6
Date: Tue, 03 Nov 2026 20:31:44 +0000
Message-ID: <582817.patch.aac861437f26@nixpkgs.nixlore.dev>
In-Reply-To: <582817@nixpkgs.nixlore.dev>
References: <582817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582817/commits/aac861437f2652f2c4c6205be286211134e855c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghr/package.nix b/pkgs/by-name/gh/ghr/package.nix
index 7715806d054e..6eb594bbd373 100644
--- a/pkgs/by-name/gh/ghr/package.nix
+++ b/pkgs/by-name/gh/ghr/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ghr";
-  version = "0.18.5";
+  version = "0.18.6";
 
   src = fetchFromGitHub {
     owner = "tcnksm";
     repo = "ghr";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-uUVZ26GE73LKQ/s0I4VX60EC5dLGA5UotJw0ndpSv0k=";
+    sha256 = "sha256-2qyplduk/fs6Du2ajkBevfUWvKLAj0mOaoNDVFGo3OM=";
   };
 
-  vendorHash = "sha256-j5wa8rK4+gjjdJP7BlixDlztHdvSHzUeTuJKitQzc1M=";
+  vendorHash = "sha256-xUjmeB05dktpAplNl1ohzm41d3K7V9cBUuGk1IEx47Q=";
 
   # Tests require a Github API token, and networking
   doCheck = false;
