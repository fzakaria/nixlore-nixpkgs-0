From: "Michael Abramo" <abramomichael@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vikunja: 2.2.2 -> 2.3.0
Date: Mon, 13 Apr 2026 16:17:18 +0000
Message-ID: <509614.patch.221d37880c11@nixpkgs.nixlore.dev>
In-Reply-To: <509614@nixpkgs.nixlore.dev>
References: <509614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509614/commits/221d37880c111663d8f3e0f7d33dba94f933ee5f
X-GitHub-Login: mabramo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vikunja/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index d03d20eea267..a2aa7c871f36 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -19,7 +19,7 @@ let
     owner = "go-vikunja";
     repo = "vikunja";
     rev = "v${version}";
-    hash = lib.fakeHash;
+    hash = "sha256-bdHiSFaN0vNQMhy6GPlpoFeYrk2CLvO7E30d8J/9GC0=";
   };
 
   frontend = stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +37,7 @@ let
         ;
       pnpm = pnpm_10_29_2;
       fetcherVersion = 3;
-      hash = lib.fakeHash;
+      hash = "sha256-cDGeIrCxZtcomu3YxikutjXpVe3EeUZ/L3+3y9yx67s=";
     };
 
     nativeBuildInputs = [
@@ -97,7 +97,7 @@ buildGoModule {
       mage
     ];
 
-  vendorHash = lib.fakeHash;
+  vendorHash = "sha256-4UMnfbwL2JFnw9KZDO5sq6XCSBUD5ejeqp6vaTbYWJc=";
 
   inherit frontend;
 
