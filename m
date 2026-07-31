From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hisat2: 2.2.2 -> 2.2.3
Date: Fri, 31 Jul 2026 21:32:37 +0000
Message-ID: <547903.patch.5a00946af201@nixpkgs.nixlore.dev>
In-Reply-To: <547903@nixpkgs.nixlore.dev>
References: <547903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547903/commits/5a00946af20100b8c3d6d3c8e85c8e5c24b0986d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hisat2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hisat2/package.nix b/pkgs/by-name/hi/hisat2/package.nix
index 105caf6de6be..d3bb555121c7 100644
--- a/pkgs/by-name/hi/hisat2/package.nix
+++ b/pkgs/by-name/hi/hisat2/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hisat2";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "DaehwanKimLab";
     repo = "hisat2";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Ub7Oe363bU+R1xGiWVDkbXGV0PWJ5x2D9de+jTJSwOA=";
+    sha256 = "sha256-NbCjQNOfR90vYbnUfZLnHlQirUxEOP3XYJ+DDl7L5w8=";
   };
 
   nativeBuildInputs = [
