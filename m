From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s3backer: minor formatting
Date: Tue, 14 Oct 2025 03:33:07 +0000
Message-ID: <451847.patch.3e22faa1a7a5@nixpkgs.nixlore.dev>
In-Reply-To: <451847@nixpkgs.nixlore.dev>
References: <451847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451847/commits/3e22faa1a7a5cb54a9afc1ed4557b355325fcd98
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s3/s3backer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s3/s3backer/package.nix b/pkgs/by-name/s3/s3backer/package.nix
index f8c932d1cd74..1fdae1bdc7f4 100644
--- a/pkgs/by-name/s3/s3backer/package.nix
+++ b/pkgs/by-name/s3/s3backer/package.nix
@@ -14,10 +14,10 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.1.6";
 
   src = fetchFromGitHub {
-    hash = "sha256-bSqkgNZFevtxyaJwoVRcWWO6ZA/Ekbp2gwSJNBmjHwI=";
-    tag = finalAttrs.version;
-    repo = "s3backer";
     owner = "archiecobbs";
+    repo = "s3backer";
+    tag = finalAttrs.version;
+    hash = "sha256-bSqkgNZFevtxyaJwoVRcWWO6ZA/Ekbp2gwSJNBmjHwI=";
   };
 
   nativeBuildInputs = [
