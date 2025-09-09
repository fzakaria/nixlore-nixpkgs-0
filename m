From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmountains: 2.11 -> 2.13
Date: Tue, 09 Sep 2025 11:03:16 +0000
Message-ID: <441433.patch.21e296885b93@nixpkgs.nixlore.dev>
In-Reply-To: <441433@nixpkgs.nixlore.dev>
References: <441433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441433/commits/21e296885b933adaf7a3cb2f62c92c455851eda7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmountains/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmountains/package.nix b/pkgs/by-name/xm/xmountains/package.nix
index bb9e70d88f1c..86b39b9ca976 100644
--- a/pkgs/by-name/xm/xmountains/package.nix
+++ b/pkgs/by-name/xm/xmountains/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmountains";
-  version = "2.11";
+  version = "2.13";
 
   src = fetchFromGitHub {
     owner = "spbooth";
     repo = "xmountains";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q2+aJ5ISoSXUW4BaAf9Qq/d+DEBSylceZNKKmN4SbQQ=";
+    hash = "sha256-8phhsC2LJc1StnTAFzOBGxbo0kL3G10XJMmOL3jIcS0=";
   };
 
   buildInputs = [
