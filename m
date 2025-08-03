From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] detox: 2.0.0 -> 3.0.1
Date: Sun, 03 Aug 2025 16:51:58 +0000
Message-ID: <430695.patch.d7fdd5f9b1ca@nixpkgs.nixlore.dev>
In-Reply-To: <430695@nixpkgs.nixlore.dev>
References: <430695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430695/commits/d7fdd5f9b1ca71c75c8979e70d15ca972eb6be9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/detox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/detox/package.nix b/pkgs/by-name/de/detox/package.nix
index aa4aa5db4ef2..03f135238759 100644
--- a/pkgs/by-name/de/detox/package.nix
+++ b/pkgs/by-name/de/detox/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "detox";
-  version = "2.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "dharple";
     repo = "detox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MMzkUh3xyyChOI1Y/mQKjnxL439mntKiMVYXuW8cPWI=";
+    hash = "sha256-/vcHN0FevouO3sWY69WJYuQK+V58C+vIejMdAWHgSAw=";
   };
 
   nativeBuildInputs = [
