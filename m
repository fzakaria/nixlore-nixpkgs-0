From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osslsigncode: 2.14 -> 2.15
Date: Fri, 06 Nov 2026 23:12:57 +0000
Message-ID: <584197.patch.86a904965d4d@nixpkgs.nixlore.dev>
In-Reply-To: <584197@nixpkgs.nixlore.dev>
References: <584197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584197/commits/86a904965d4d65fb063e309c735a367b2f831048
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osslsigncode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osslsigncode/package.nix b/pkgs/by-name/os/osslsigncode/package.nix
index 06afc90d5f06..a594864d99d9 100644
--- a/pkgs/by-name/os/osslsigncode/package.nix
+++ b/pkgs/by-name/os/osslsigncode/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osslsigncode";
-  version = "2.14";
+  version = "2.15";
 
   src = fetchFromGitHub {
     owner = "mtrojnar";
     repo = "osslsigncode";
     rev = finalAttrs.version;
-    sha256 = "sha256-jAiGW6B3wxasESvpMRYxh0sWIPkV7L37owpwlNNlyxs=";
+    sha256 = "sha256-MMfCxDQ556YkRudDblDAz/ws0L5qn+X5/HbmYymEZPM=";
   };
 
   nativeBuildInputs = [
