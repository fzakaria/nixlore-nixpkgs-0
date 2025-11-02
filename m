From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] btdu: 0.6.1 -> 0.7.0
Date: Sun, 02 Nov 2025 18:44:48 +0000
Message-ID: <457875.patch.76b8a9dd77dd@nixpkgs.nixlore.dev>
In-Reply-To: <457875@nixpkgs.nixlore.dev>
References: <457875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457875/commits/76b8a9dd77dd751584cceacce59c41d6695c0933
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btdu/dub-lock.json | 4 ++--
 pkgs/by-name/bt/btdu/package.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bt/btdu/dub-lock.json b/pkgs/by-name/bt/btdu/dub-lock.json
index b10b2f81931c..97205ebc8290 100644
--- a/pkgs/by-name/bt/btdu/dub-lock.json
+++ b/pkgs/by-name/bt/btdu/dub-lock.json
@@ -1,8 +1,8 @@
 {
   "dependencies": {
     "ae": {
-      "version": "0.0.3655",
-      "sha256": "0d7qy66nyxqva66chqcvf0jw9ajyvmkh98gci2cs2qlj2srb2lbn"
+      "version": "0.0.3701",
+      "sha256": "0vf458cvr8mmvjr87g2i6yhn7yyz1cg4lbixf62b9qnszd88j2q2"
     },
     "btrfs": {
       "version": "0.0.21",
diff --git a/pkgs/by-name/bt/btdu/package.nix b/pkgs/by-name/bt/btdu/package.nix
index e975a065b2ab..f80f0aaedb26 100644
--- a/pkgs/by-name/bt/btdu/package.nix
+++ b/pkgs/by-name/bt/btdu/package.nix
@@ -8,13 +8,13 @@
 
 buildDubPackage rec {
   pname = "btdu";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "CyberShadow";
     repo = "btdu";
     rev = "v${version}";
-    hash = "sha256-LAArbq59ZYbOZAOmsEYXsruC4j8wjAzFTEha6kh6uE0=";
+    hash = "sha256-sPNnM3UAtV39vDWz6MpaGob1ckVkgQPZory0OZW25oQ=";
   };
 
   dubLock = ./dub-lock.json;
