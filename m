From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] last: 1654 -> 1655
Date: Thu, 03 Dec 2026 12:52:46 +0000
Message-ID: <597049.patch.3a2ff71e9732@nixpkgs.nixlore.dev>
In-Reply-To: <597049@nixpkgs.nixlore.dev>
References: <597049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597049/commits/3a2ff71e973285f79d05380932950e984885958d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/last/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/last/package.nix b/pkgs/by-name/la/last/package.nix
index ffcd0b285b8d..dc20303aa20f 100644
--- a/pkgs/by-name/la/last/package.nix
+++ b/pkgs/by-name/la/last/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "last";
-  version = "1654";
+  version = "1655";
 
   src = fetchFromGitLab {
     owner = "mcfrith";
     repo = "last";
     tag = finalAttrs.version;
-    hash = "sha256-IN9rNrlt3ARmV1WnS4abF9PNRcWkRnREo2HYAAO/IKk=";
+    hash = "sha256-bfEZlZbxvUAY7tbyWnsQrzEBW+H5CKh3GMEFG8nfA/o=";
   };
 
   nativeBuildInputs = [
