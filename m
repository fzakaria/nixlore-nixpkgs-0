From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] btdu: 0.6.0 -> 0.6.1
Date: Sun, 02 Nov 2025 18:44:47 +0000
Message-ID: <457875.patch.b62940ae71a8@nixpkgs.nixlore.dev>
In-Reply-To: <457875@nixpkgs.nixlore.dev>
References: <457875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457875/commits/b62940ae71a8383aa10ae92d01ed1ec0f25616e9
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btdu/dub-lock.json | 4 ++--
 pkgs/by-name/bt/btdu/package.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bt/btdu/dub-lock.json b/pkgs/by-name/bt/btdu/dub-lock.json
index 24c204b95a8f..b10b2f81931c 100644
--- a/pkgs/by-name/bt/btdu/dub-lock.json
+++ b/pkgs/by-name/bt/btdu/dub-lock.json
@@ -1,8 +1,8 @@
 {
   "dependencies": {
     "ae": {
-      "version": "0.0.3461",
-      "sha256": "1mk075r3bas8s699y6sc4fxbdyjhc9cm6qxcqqaj0di9ijb71fq1"
+      "version": "0.0.3655",
+      "sha256": "0d7qy66nyxqva66chqcvf0jw9ajyvmkh98gci2cs2qlj2srb2lbn"
     },
     "btrfs": {
       "version": "0.0.21",
diff --git a/pkgs/by-name/bt/btdu/package.nix b/pkgs/by-name/bt/btdu/package.nix
index 617426d26099..e975a065b2ab 100644
--- a/pkgs/by-name/bt/btdu/package.nix
+++ b/pkgs/by-name/bt/btdu/package.nix
@@ -8,13 +8,13 @@
 
 buildDubPackage rec {
   pname = "btdu";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "CyberShadow";
     repo = "btdu";
     rev = "v${version}";
-    hash = "sha256-B8ojxdXibeNEZay9S5lzpB6bTKNB2ZI6AQ3XKUHioE0=";
+    hash = "sha256-LAArbq59ZYbOZAOmsEYXsruC4j8wjAzFTEha6kh6uE0=";
   };
 
   dubLock = ./dub-lock.json;
