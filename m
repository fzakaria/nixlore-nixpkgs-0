From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcpkg: 2026.06.24 -> 2026.10.16
Date: Sun, 02 Aug 2026 03:01:40 +0000
Message-ID: <548299.patch.6cc716c64f97@nixpkgs.nixlore.dev>
In-Reply-To: <548299@nixpkgs.nixlore.dev>
References: <548299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548299/commits/6cc716c64f9724ea7c0e12c8f201e3a99a03fb7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
index 45b9f505aba5..b8816a780a9f 100644
--- a/pkgs/by-name/vc/vcpkg/package.nix
+++ b/pkgs/by-name/vc/vcpkg/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vcpkg";
-  version = "2026.06.24";
+  version = "2026.10.16";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vcpkg";
     tag = finalAttrs.version;
-    hash = "sha256-pPTN+Oy9CwcgeJx7nXK0K65JQDWiQdytbqA9e2cXgkY=";
+    hash = "sha256-E8mVKVEZAxxmgnT3SSVyW2n8U2MjFQKNT2kPTewx/CM=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
