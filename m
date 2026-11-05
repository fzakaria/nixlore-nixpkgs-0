From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testssl: 3.2.4 -> 3.2.5
Date: Thu, 05 Nov 2026 03:26:12 +0000
Message-ID: <583443.patch.b4bf1397f0fa@nixpkgs.nixlore.dev>
In-Reply-To: <583443@nixpkgs.nixlore.dev>
References: <583443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583443/commits/b4bf1397f0faafbf3dca59183e5ad68c728ccaa7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testssl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/testssl/package.nix b/pkgs/by-name/te/testssl/package.nix
index a506986fc6e5..99651cafcfe7 100644
--- a/pkgs/by-name/te/testssl/package.nix
+++ b/pkgs/by-name/te/testssl/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "testssl.sh";
-  version = "3.2.4";
+  version = "3.2.5";
 
   src = fetchFromGitHub {
     owner = "testssl";
     repo = "testssl.sh";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-mZBERNCgLga13+BtzkpXNurDz9ZI6p9flfr+W7WoTiU=";
+    sha256 = "sha256-WeKfr8puCnMgcF1uz6DwqKfvfeOguPPCoTcFnabnnUk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
