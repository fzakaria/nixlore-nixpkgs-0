From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.4-unstable-2026-08-06 -> 1.9.4-unstable-2026-08-15
Date: Sun, 16 Aug 2026 06:46:23 +0000
Message-ID: <553232.patch.00855eba2c16@nixpkgs.nixlore.dev>
In-Reply-To: <553232@nixpkgs.nixlore.dev>
References: <553232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553232/commits/00855eba2c168bd2074355ba639876626d52515f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 4fa9d11908ca..42e20c98d621 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.4-unstable-2026-08-06";
+  version = "1.9.4-unstable-2026-08-15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "d45f14c04dd5cee64cdd6d1c560a1e3e1e9efd05";
-    hash = "sha256-Y+kEHp5eEi+ydf87WIwK6xzzohCNrmM5Q5Bv9/RmjdQ=";
+    rev = "3187384e4078d91848bd22ea0dc8eb5fe2866f59";
+    hash = "sha256-v5f7bSpfc3Up7sdnd+ILVG+crB4Aiw8uUfdR/QdZXVw=";
   };
 
   build-system = with python3Packages; [
