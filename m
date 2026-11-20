From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panvimdoc: 6.0.0 -> 6.1.0
Date: Fri, 20 Nov 2026 00:45:31 +0000
Message-ID: <590684.patch.7a716d40f1f9@nixpkgs.nixlore.dev>
In-Reply-To: <590684@nixpkgs.nixlore.dev>
References: <590684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590684/commits/7a716d40f1f9d2c5928fe99b6e16fdada8c28a1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panvimdoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
index 475ef95d23e2..ab77358579e2 100644
--- a/pkgs/by-name/pa/panvimdoc/package.nix
+++ b/pkgs/by-name/pa/panvimdoc/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "panvimdoc";
-  version = "6.0.0";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "kdheepak";
     repo = "panvimdoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a0Yom5YW/3jENySjIrkupsPSssYFm8KX7sC93IALnQc=";
+    hash = "sha256-fr7OEeVNhxbNAMJYlyhMnle+HPPPv7HVRWMadkyi4z4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
