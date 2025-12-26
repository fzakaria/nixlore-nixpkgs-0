From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prow: 0-unstable-2025-12-18 -> 0-unstable-2025-12-23
Date: Fri, 26 Dec 2025 20:47:07 +0000
Message-ID: <474430.patch.55156b7eda59@nixpkgs.nixlore.dev>
In-Reply-To: <474430@nixpkgs.nixlore.dev>
References: <474430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474430/commits/55156b7eda59b0e6758dd7b4010ac8839ba70c31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prow/package.nix b/pkgs/by-name/pr/prow/package.nix
index b12695f4f56a..5f4a86ebebf4 100644
--- a/pkgs/by-name/pr/prow/package.nix
+++ b/pkgs/by-name/pr/prow/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule rec {
   pname = "prow";
-  version = "0-unstable-2025-12-18";
-  rev = "6bd26c8c553779752ecd8b21d8d32cb7067a8e71";
+  version = "0-unstable-2025-12-23";
+  rev = "f0341d7b566080979b11661dc61a98f64db0d028";
 
   src = fetchFromGitHub {
     inherit rev;
 
     owner = "kubernetes-sigs";
     repo = "prow";
-    hash = "sha256-ImjNTj0VdPrH0C0FKfH8AgfUFWGr0VD6GNACeTR2THU=";
+    hash = "sha256-V0tdABcZ/ob3duUkKbdcLn4AyOA8um7WkcohoH5J/pQ=";
   };
 
   vendorHash = "sha256-/ZAnYxUHHq+tqk0hcJrt6ZrpDDRqyLITWGL/hgW4A6A=";
