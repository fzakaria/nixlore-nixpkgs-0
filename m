From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openspec: 2.2.0 -> 2.3.0
Date: Mon, 07 Dec 2026 23:29:52 +0000
Message-ID: <599001.patch.d87bc7116c0c@nixpkgs.nixlore.dev>
In-Reply-To: <599001@nixpkgs.nixlore.dev>
References: <599001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599001/commits/d87bc7116c0c968dd96d251411d622bb2d7a3634
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
index b4f30db628dd..657b83895ce1 100644
--- a/pkgs/by-name/op/openspec/package.nix
+++ b/pkgs/by-name/op/openspec/package.nix
@@ -13,7 +13,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openspec";
-  version = "2.2.0";
+  version = "2.3.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -21,14 +21,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "Fission-AI";
     repo = "OpenSpec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uReJeecR02bVFvH0HWn2yjAzQxphwvb46sNGXjt3gOw=";
+    hash = "sha256-kOFu70px3KKeu3ObiZiV9HoRWLTkjHH4bsWTyWGjkDE=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-J72+/KxrZcB88SIu6WRHgjtpfaeI/OAiPWDne4mmmBk=";
+    hash = "sha256-ZDqOWsk6S+H4jsLBSnjG7mMVJ4IxAmzaebIWJQ7+mZI=";
   };
 
   nativeBuildInputs = [
