From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4est-dbg: 2.8.7 -> 2.8.8
Date: Mon, 23 Nov 2026 21:21:25 +0000
Message-ID: <592267.patch.e0052a2d4395@nixpkgs.nixlore.dev>
In-Reply-To: <592267@nixpkgs.nixlore.dev>
References: <592267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592267/commits/e0052a2d4395d97878911f27a97fa1e915d8f58f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p4/p4est/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/p4/p4est/package.nix b/pkgs/by-name/p4/p4est/package.nix
index 8733a128f454..3c882fb2f214 100644
--- a/pkgs/by-name/p4/p4est/package.nix
+++ b/pkgs/by-name/p4/p4est/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "p4est";
-  version = "2.8.7";
+  version = "2.8.8";
 
   src = fetchFromGitHub {
     owner = "cburstedde";
     repo = "p4est";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8JvKaYOP4IO1Xmim74KNHvMLOV3y9VRoT76RBCaRyhI=";
+    hash = "sha256-JMKKT70s74ptR6zf4GD1H9EmXUqjiqYCrgcXVQ7/ja0=";
   };
 
   strictDeps = true;
