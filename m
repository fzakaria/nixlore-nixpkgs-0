From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoofdpi: 0.12.0 -> 1.1.3
Date: Mon, 24 Nov 2025 23:46:50 +0000
Message-ID: <464748.patch.2709a04519f4@nixpkgs.nixlore.dev>
In-Reply-To: <464748@nixpkgs.nixlore.dev>
References: <464748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464748/commits/2709a04519f40a8a7d6a02aa1434b78adf70b3d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoofdpi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
index 8f029500391c..5b62b1f64195 100644
--- a/pkgs/by-name/sp/spoofdpi/package.nix
+++ b/pkgs/by-name/sp/spoofdpi/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "SpoofDPI";
-  version = "0.12.0";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "xvzc";
     repo = "SpoofDPI";
     rev = "v${version}";
-    hash = "sha256-m4fhFhZLuWT1diDlDTmTsNrckKTjhEZbhciv44FZcro=";
+    hash = "sha256-2rbv81dDXZwXCnO21ol5lqH8i6aSbjrBtGDK0PeNNWA=";
   };
 
-  vendorHash = "sha256-47Gt5SI6VXq4+1T0LxFvQoYNk+JqTt3DonDXLfmFBzw=";
+  vendorHash = "sha256-NvFqfM+5/2r4jn1Krno5HOnmKTlX0oq/mw2Hnak9Bm0=";
 
   meta = {
     homepage = "https://github.com/xvzc/SpoofDPI";
