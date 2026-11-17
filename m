From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zet: 2.0.1 -> 2.1.0
Date: Tue, 17 Nov 2026 09:38:14 +0000
Message-ID: <589425.patch.cfa31cc3a57f@nixpkgs.nixlore.dev>
In-Reply-To: <589425@nixpkgs.nixlore.dev>
References: <589425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589425/commits/cfa31cc3a57f868a450c6f792172bb4e71f37a8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zet/package.nix b/pkgs/by-name/ze/zet/package.nix
index 9c5bee472b61..0ab7d29759ea 100644
--- a/pkgs/by-name/ze/zet/package.nix
+++ b/pkgs/by-name/ze/zet/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zet";
-  version = "2.0.1";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "yarrow";
     repo = "zet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WnB2kxfWdWZCRqlSUL0cV4l9dIUr+cm7QCXF6F1ktt0=";
+    hash = "sha256-aJF9y354tem2b6qbZg8LSoRhnKDaUVfgt5z+NsRM2Ag=";
   };
 
-  cargoHash = "sha256-EIj2BUVS1tbY+kxUnpu1C+0+n68gTFZbp45f5UNidtY=";
+  cargoHash = "sha256-qtQ71JLXCrkcOZ4fYA1FihwNJF8W5x21hRYmWEiwNps=";
 
   # tests fail with `--release`
   # https://github.com/yarrow/zet/pull/7
