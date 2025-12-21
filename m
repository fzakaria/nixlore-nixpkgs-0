From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtdialog: 1.4 -> 1.6
Date: Sun, 21 Dec 2025 20:03:23 +0000
Message-ID: <473069.patch.4ef291fd502d@nixpkgs.nixlore.dev>
In-Reply-To: <473069@nixpkgs.nixlore.dev>
References: <473069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473069/commits/4ef291fd502dd63c5b57ea480d616dbdf11810ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtdialog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtdialog/package.nix b/pkgs/by-name/gt/gtdialog/package.nix
index 55ed478ceb4e..bcfe50d7324b 100644
--- a/pkgs/by-name/gt/gtdialog/package.nix
+++ b/pkgs/by-name/gt/gtdialog/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtdialog";
-  version = "1.4";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "orbitalquark";
     repo = "gtdialog";
     rev = "gtdialog_${finalAttrs.version}";
-    hash = "sha256-BJZP91HzGBm/G5sbKi3jyKQ2LD7l/PC1AoljthNxWtU=";
+    hash = "sha256-TdYwT4bC+crTSNGJIr1Nno+/h1YgxNp0BR5MQtxdrVg=";
   };
 
   nativeBuildInputs = [
