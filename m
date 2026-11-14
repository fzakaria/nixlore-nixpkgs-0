From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hebcal: 5.17.0 -> 5.18.0
Date: Sat, 14 Nov 2026 03:48:18 +0000
Message-ID: <587950.patch.bf80c1ca5e53@nixpkgs.nixlore.dev>
In-Reply-To: <587950@nixpkgs.nixlore.dev>
References: <587950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587950/commits/bf80c1ca5e53ebd76b37d4f460a25b6a88b4877f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hebcal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/hebcal/package.nix b/pkgs/by-name/he/hebcal/package.nix
index 7f26f4318f39..f443d10b9293 100644
--- a/pkgs/by-name/he/hebcal/package.nix
+++ b/pkgs/by-name/he/hebcal/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "hebcal";
-  version = "5.17.0";
+  version = "5.18.0";
 
   src = fetchFromGitHub {
     owner = "hebcal";
     repo = "hebcal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IZUuIFEtJuUQNR2dWlfv0K3ffQw/eFx5kMmxLrinTlA=";
+    hash = "sha256-YQ0w2+DOay9f9wS7XnBuK1Lk8ozrc86EGb2b+Rno6Ng=";
   };
 
   vendorHash = null;
