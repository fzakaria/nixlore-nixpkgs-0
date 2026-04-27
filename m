From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] functionalplus: 0.2.27 -> 0.2.28
Date: Mon, 27 Apr 2026 15:36:26 +0000
Message-ID: <514071.patch.d70657d0462f@nixpkgs.nixlore.dev>
In-Reply-To: <514071@nixpkgs.nixlore.dev>
References: <514071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514071/commits/d70657d0462f1fe4c9cdd7ed235c02b0ed260ff9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/functionalplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/functionalplus/package.nix b/pkgs/by-name/fu/functionalplus/package.nix
index c954005ebc05..b8594f42057f 100644
--- a/pkgs/by-name/fu/functionalplus/package.nix
+++ b/pkgs/by-name/fu/functionalplus/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "functionalplus";
-  version = "0.2.27";
+  version = "0.2.28";
 
   src = fetchFromGitHub {
     owner = "Dobiasd";
     repo = "FunctionalPlus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LlWdzxfFkbfkb9wAmpb86Ah97pWlW3w7DdW6JPu1xdc=";
+    hash = "sha256-cXZGiiuxrsYic3PMLj4F7fTPfTsWugChrFqrzI6cLt4=";
   };
 
   nativeBuildInputs = [ cmake ];
