From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: 26.11.17 -> 26.12.5
Date: Wed, 09 Dec 2026 23:04:15 +0000
Message-ID: <600081.patch.8cfdf0769527@nixpkgs.nixlore.dev>
In-Reply-To: <600081@nixpkgs.nixlore.dev>
References: <600081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600081/commits/8cfdf0769527885c17464d663c008bcc21ae0377
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
index 9277b9a6c275..06d68e931c6d 100644
--- a/pkgs/by-name/qo/qownnotes/package.nix
+++ b/pkgs/by-name/qo/qownnotes/package.nix
@@ -19,11 +19,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "qownnotes";
   appname = "QOwnNotes";
-  version = "26.11.17";
+  version = "26.12.5";
 
   src = fetchurl {
     url = "https://github.com/pbek/QOwnNotes/releases/download/v${finalAttrs.version}/qownnotes-${finalAttrs.version}.tar.xz";
-    hash = "sha256-p75C0jHsdxADZWKnae0zdqXdDnLrE/LXXCkKxPK44JQ=";
+    hash = "sha256-jTsfqOt8Gsm2vL5xuDPxccRan/jNOJukRdEZCdkQubw=";
   };
 
   nativeBuildInputs = [
