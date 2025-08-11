From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolbox: 0.0.99.3 -> 0.2
Date: Mon, 11 Aug 2025 13:59:21 +0000
Message-ID: <432812.patch.feb6cc027e88@nixpkgs.nixlore.dev>
In-Reply-To: <432812@nixpkgs.nixlore.dev>
References: <432812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432812/commits/feb6cc027e880e739a454b17334ab4d4e205f363
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolbox/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/toolbox/package.nix b/pkgs/by-name/to/toolbox/package.nix
index 36a28569ed89..273f7975349c 100644
--- a/pkgs/by-name/to/toolbox/package.nix
+++ b/pkgs/by-name/to/toolbox/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule rec {
   pname = "toolbox";
-  version = "0.0.99.3";
+  version = "0.2";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "toolbox";
-    rev = version;
-    hash = "sha256-9HiWgEtaMypLOwXJ6Xg3grLSZOQ4NInZtcvLPV51YO8=";
+    tag = version;
+    hash = "sha256-0RSnCZQP0KzsrX5L7I8kwCxqTICbpixByQOdq3+pYPY=";
   };
 
   patches = [ ./glibc.patch ];
 
-  vendorHash = "sha256-k79TcC9voQROpJnyZ0RsqxJnBT83W5Z+D+D3HnuQGsI=";
+  vendorHash = "sha256-q7CN9uNxGMNggMyuDmAchQBSOMH+cxiO11qU6W5p3C8=";
 
   postPatch = ''
     substituteInPlace src/cmd/create.go --subst-var-by glibc ${glibc}
