From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vcpkg: 2026.06.24 -> 2026.07.29
Date: Thu, 13 Aug 2026 02:57:11 +0000
Message-ID: <552097.patch.3dfc75135bf9@nixpkgs.nixlore.dev>
In-Reply-To: <552097@nixpkgs.nixlore.dev>
References: <552097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552097/commits/3dfc75135bf99f642e78ce816250ed0b2b57ead8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
index 45b9f505aba5..d2dc93768d38 100644
--- a/pkgs/by-name/vc/vcpkg/package.nix
+++ b/pkgs/by-name/vc/vcpkg/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vcpkg";
-  version = "2026.06.24";
+  version = "2026.07.29";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vcpkg";
     tag = finalAttrs.version;
-    hash = "sha256-pPTN+Oy9CwcgeJx7nXK0K65JQDWiQdytbqA9e2cXgkY=";
+    hash = "sha256-txjCg9zkadS+ub0gNkf621zVT4FIwtpSVVpYhuG/l1o=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
