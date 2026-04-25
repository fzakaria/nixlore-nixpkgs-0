From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qiv: 3.0.2 -> 3.0.4
Date: Sat, 25 Apr 2026 12:32:49 +0000
Message-ID: <513357.patch.618a7ebce326@nixpkgs.nixlore.dev>
In-Reply-To: <513357@nixpkgs.nixlore.dev>
References: <513357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513357/commits/618a7ebce3263b039d22c99622cde5743eaa8199
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qiv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qi/qiv/package.nix b/pkgs/by-name/qi/qiv/package.nix
index 910ff960d594..045ba509eb6c 100644
--- a/pkgs/by-name/qi/qiv/package.nix
+++ b/pkgs/by-name/qi/qiv/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qiv";
-  version = "3.0.2";
+  version = "3.0.4";
 
   src = fetchFromCodeberg {
     owner = "ciberandy";
     repo = "qiv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U++ZyJ0cVa5x/1Me7Em1W33jAYe3Q/TfMZgPj71ZaFA=";
+    hash = "sha256-5VnId+2RbtS1Aq036X2bby+R2SemqgoDBdEnWhXs2Qo=";
   };
 
   nativeBuildInputs = [ pkg-config ];
