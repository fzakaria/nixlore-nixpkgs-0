From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ricochet-refresh: 3.0.47 -> 3.0.48
Date: Tue, 01 Dec 2026 00:22:04 +0000
Message-ID: <595877.patch.89926619e270@nixpkgs.nixlore.dev>
In-Reply-To: <595877@nixpkgs.nixlore.dev>
References: <595877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595877/commits/89926619e270097d7b4d231b07c23430b174f160
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ricochet-refresh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
index feb821c5e773..59bc8e5f3956 100644
--- a/pkgs/by-name/ri/ricochet-refresh/package.nix
+++ b/pkgs/by-name/ri/ricochet-refresh/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ricochet-refresh";
-  version = "3.0.47";
+  version = "3.0.48";
 
   src = fetchFromGitHub {
     owner = "blueprint-freespeech";
     repo = "ricochet-refresh";
     tag = "v${finalAttrs.version}-release";
     fetchSubmodules = true;
-    hash = "sha256-UFo3oz+A2/yiRx42W2KoxEtilxtZtKPW6v3gje/N9tY=";
+    hash = "sha256-L7ds1qyiS20kYSh/xrZ/m7tB2O+O0l0DNrWDqTP5OFg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
