From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlibm: 0.8.7 -> 0.8.8
Date: Wed, 02 Sep 2026 12:34:41 +0000
Message-ID: <559120.patch.d4a13a495e23@nixpkgs.nixlore.dev>
In-Reply-To: <559120@nixpkgs.nixlore.dev>
References: <559120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559120/commits/d4a13a495e235bdf5abbe37fb580cd930ddb36dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlibm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openlibm/package.nix b/pkgs/by-name/op/openlibm/package.nix
index 5a47a1fc0c8c..a420549684ab 100644
--- a/pkgs/by-name/op/openlibm/package.nix
+++ b/pkgs/by-name/op/openlibm/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openlibm";
-  version = "0.8.7";
+  version = "0.8.8";
 
   src = fetchFromGitHub {
     owner = "JuliaMath";
     repo = "openlibm";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fSEszCJ1PXkSydTLk8KAyu7zffUrKf+7a1ZDf3Wl/lE=";
+    sha256 = "sha256-vBy7VhYPmmaIbDN6SAXkbbM2xDh1XiIqEnYpnzop+Zg=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
