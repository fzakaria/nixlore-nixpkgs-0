From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signwriting: set pname and version
Date: Tue, 03 Feb 2026 23:23:03 +0000
Message-ID: <486748.patch.8e6fb305fe9c@nixpkgs.nixlore.dev>
In-Reply-To: <486748@nixpkgs.nixlore.dev>
References: <486748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486748/commits/8e6fb305fe9c5460b3d91be644485be4fa4f0701
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signwriting/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signwriting/package.nix b/pkgs/by-name/si/signwriting/package.nix
index 8be44d199ce1..d7912896950b 100644
--- a/pkgs/by-name/si/signwriting/package.nix
+++ b/pkgs/by-name/si/signwriting/package.nix
@@ -4,8 +4,11 @@
   fetchurl,
 }:
 
-runCommand "signwriting-1.1.4"
+runCommand "signwriting"
   {
+    pname = "signwriting";
+    version = "1.1.4";
+
     src1 = fetchurl {
       url = "https://github.com/Slevinski/signwriting_2010_fonts/raw/61c8e7123a1168657b5d34d85266a637f67b9d2b/fonts/SignWriting%202010.ttf";
       name = "SignWriting_2010.ttf";
