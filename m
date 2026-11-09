From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cplay-ng: 5.5.0 -> 5.6.0
Date: Mon, 09 Nov 2026 13:12:06 +0000
Message-ID: <585445.patch.84cc9415b6ff@nixpkgs.nixlore.dev>
In-Reply-To: <585445@nixpkgs.nixlore.dev>
References: <585445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585445/commits/84cc9415b6ff85e2f62c22dc9f2566ebfacedf62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cplay-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cplay-ng/package.nix b/pkgs/by-name/cp/cplay-ng/package.nix
index 93fde3dd631a..7aa68f7a8bdc 100644
--- a/pkgs/by-name/cp/cplay-ng/package.nix
+++ b/pkgs/by-name/cp/cplay-ng/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cplay-ng";
-  version = "5.5.0";
+  version = "5.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xi";
     repo = "cplay-ng";
     tag = finalAttrs.version;
-    hash = "sha256-Pc2cneDGNE8EqRi21h/B25jGUZJteXlGxlRgbzcyVKM=";
+    hash = "sha256-5tQjycSw1RsfAg1UC0Qxudpu87sB3S825EdEWj6GNMw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
