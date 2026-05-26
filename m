From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kent: 497 -> 498
Date: Tue, 26 May 2026 09:41:08 +0000
Message-ID: <524387.patch.74dd0bf18e66@nixpkgs.nixlore.dev>
In-Reply-To: <524387@nixpkgs.nixlore.dev>
References: <524387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524387/commits/74dd0bf18e665c4cd22429d2c41534b5abcd810e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kent/package.nix b/pkgs/by-name/ke/kent/package.nix
index c1c94e345c30..094cf91ea90e 100644
--- a/pkgs/by-name/ke/kent/package.nix
+++ b/pkgs/by-name/ke/kent/package.nix
@@ -19,13 +19,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kent";
-  version = "497";
+  version = "498";
 
   src = fetchFromGitHub {
     owner = "ucscGenomeBrowser";
     repo = "kent";
     tag = "v${finalAttrs.version}_base";
-    hash = "sha256-VXm/JwudwNqZhwp7iC/BjQ/grc+9kOFn/t43ceayC4c=";
+    hash = "sha256-8QemUemf4IKjj3UdVZRpuvngXJgSxv9LVX9ZYqJ1ShI=";
   };
 
   nativeBuildInputs = [ writableTmpDirAsHomeHook ];
