From: "MeckeDev" <crafted.mecke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cs2-chat-translator: clean up comments
Date: Fri, 13 Mar 2026 20:17:40 +0000
Message-ID: <499663.patch.bf560aadfb16@nixpkgs.nixlore.dev>
In-Reply-To: <499663@nixpkgs.nixlore.dev>
References: <499663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499663/commits/bf560aadfb16753e8575f53d6ac8b47bf5fb9ff4
X-GitHub-Login: MeckeDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/cs2-chat-translator/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cs/cs2-chat-translator/package.nix b/pkgs/by-name/cs/cs2-chat-translator/package.nix
index 95bdd6603a21..13d9636333bc 100644
--- a/pkgs/by-name/cs/cs2-chat-translator/package.nix
+++ b/pkgs/by-name/cs/cs2-chat-translator/package.nix
@@ -1,4 +1,4 @@
-{
+{ 
   lib,
   buildNpmPackage,
   fetchFromGitHub,
@@ -13,7 +13,7 @@ buildNpmPackage {
   src = fetchFromGitHub {
     owner = "MeckeDev";
     repo = "cs2-chat-translator";
-    rev = "main"; # besser: Tag wie v0.1.0, wenn du einen setzt
+    rev = "main";
     sha256 = "sha256-KgWLpuUe4vyTNS89NnN2GtQsyGraCMuKgv91zNPdVoQ=";
   };
 
@@ -43,7 +43,5 @@ buildNpmPackage {
     homepage = "https://github.com/MeckeDev/cs2-chat-translator";
     license = licenses.mit;
     platforms = platforms.linux;
-    # optional, wenn du dich als Maintainer in nixpkgs einträgst:
-    # maintainers = with maintainers; [ meckeDev ];
   };
 }
