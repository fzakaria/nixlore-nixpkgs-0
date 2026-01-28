From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vja: 4.10.1 -> 5.0.0
Date: Wed, 28 Jan 2026 12:40:51 +0000
Message-ID: <484718.patch.370a8f4bbd5e@nixpkgs.nixlore.dev>
In-Reply-To: <484718@nixpkgs.nixlore.dev>
References: <484718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484718/commits/370a8f4bbd5e5945e27d03cb893c37444f01f9c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vj/vja/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vj/vja/package.nix b/pkgs/by-name/vj/vja/package.nix
index 65c683a25c8f..fe98be476726 100644
--- a/pkgs/by-name/vj/vja/package.nix
+++ b/pkgs/by-name/vj/vja/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "vja";
-  version = "4.10.1";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ce72";
     repo = "vja";
     tag = version;
-    hash = "sha256-J2GX0t7hPLqqI2n8H0kDboGfpRff3+lHM3026fTX5rs=";
+    hash = "sha256-ny0ZKsAwjHgN/8XBewYRiKt3YK3XyKshmJVQsKJrwog=";
   };
 
   build-system = [
