From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twmn: 2025_03_06 -> 2025_10_23
Date: Thu, 23 Oct 2025 12:49:28 +0000
Message-ID: <454883.patch.3a83ba5a76c3@nixpkgs.nixlore.dev>
In-Reply-To: <454883@nixpkgs.nixlore.dev>
References: <454883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454883/commits/3a83ba5a76c3aab0e7dc9903cd82a0e84c12f226
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/twmn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/twmn/default.nix b/pkgs/applications/misc/twmn/default.nix
index bdf7ec15c384..4f84bf31bc34 100644
--- a/pkgs/applications/misc/twmn/default.nix
+++ b/pkgs/applications/misc/twmn/default.nix
@@ -10,13 +10,13 @@
 
 mkDerivation rec {
   pname = "twmn";
-  version = "2025_03_06";
+  version = "2025_10_23";
 
   src = fetchFromGitHub {
     owner = "sboli";
     repo = "twmn";
     tag = version;
-    hash = "sha256-JQhONBcTJUzsKJY6YstC6HB4d/t8vf155/lN4UUv4l4=";
+    hash = "sha256-/yQtwoolGhtn19I+vus27OjaZgXXfhnWKQi+rUMozCY=";
   };
 
   nativeBuildInputs = [
