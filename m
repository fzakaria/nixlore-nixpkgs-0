From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.4-unstable-2026-08-15 -> 1.9.4-unstable-2026-08-31
Date: Fri, 04 Sep 2026 09:26:59 +0000
Message-ID: <559834.patch.0067064153f4@nixpkgs.nixlore.dev>
In-Reply-To: <559834@nixpkgs.nixlore.dev>
References: <559834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559834/commits/0067064153f43f3aa985aefafcef5c868d5f6cf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 42e20c98d621..e99ba89ac4ff 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.4-unstable-2026-08-15";
+  version = "1.9.4-unstable-2026-08-31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "3187384e4078d91848bd22ea0dc8eb5fe2866f59";
-    hash = "sha256-v5f7bSpfc3Up7sdnd+ILVG+crB4Aiw8uUfdR/QdZXVw=";
+    rev = "378640829b10696b901ee2835ac3fa1acd980aed";
+    hash = "sha256-xNH3z/7lXIcLtk9PimA5GZZz22sGETp8S8YyGMF0AuQ=";
   };
 
   build-system = with python3Packages; [
