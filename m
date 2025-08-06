From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonmail-desktop: 1.8.1 -> 1.9.0
Date: Wed, 06 Aug 2025 15:21:03 +0000
Message-ID: <431481.patch.21435454e233@nixpkgs.nixlore.dev>
In-Reply-To: <431481@nixpkgs.nixlore.dev>
References: <431481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431481/commits/21435454e233f1e99f5d8f9f3c3340da5559bb3f
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonmail-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index 8d68de64150e..de92032c93f1 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -9,7 +9,7 @@
 }:
 let
   mainProgram = "proton-mail";
-  version = "1.8.1";
+  version = "1.9.0";
 
 in
 stdenv.mkDerivation {
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://proton.me/download/mail/linux/${version}/ProtonMail-desktop-beta.deb";
-    sha256 = "sha256-Qzl0OaPO2OAgKb7tMWfkSyDyxvFdiOnL9CWI5z2ndMM=";
+    sha256 = "sha256-8gUkWDBLzilmLrZCHRjf8EPYrjyHpwpA7ZIU4FQ1azA=";
   };
 
   dontConfigure = true;
