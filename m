From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] changie: 1.26.0 -> 1.27.0
Date: Sun, 06 Dec 2026 17:29:17 +0000
Message-ID: <598381.patch.0dba94ed8c98@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/0dba94ed8c9872bfeeb66c9aff6b1df238272c12
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/changie/package.nix b/pkgs/by-name/ch/changie/package.nix
index 1d80caef3722..f95243805131 100644
--- a/pkgs/by-name/ch/changie/package.nix
+++ b/pkgs/by-name/ch/changie/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "changie";
-  version = "1.26.0";
+  version = "1.27.0";
 
   src = fetchFromGitHub {
     owner = "miniscruff";
     repo = "changie";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-E0nOrXgP8iT8kkwzAbVBmRJHCOK6cSbS/S8Rur3iFGg=";
+    hash = "sha256-H155FlUOaAePZJi5Lp8UrD+DCOrxIWlN1W0ZtoA1mFg=";
   };
 
-  vendorHash = "sha256-+N/h5kNEiSFe1fnzuk/oqf8g0eND4SgHCN/HM9oOgoE=";
+  vendorHash = "sha256-ahY7HomlemYLtnuNf8+Tn+9TR8DCC9IgkURVSQf67bo=";
 
   nativeBuildInputs = [
     installShellFiles
