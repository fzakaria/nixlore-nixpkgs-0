From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turso: 0.4.0 -> 0.6.0-pre.11
Date: Fri, 27 Mar 2026 16:46:53 +0000
Message-ID: <504151.patch.04ceaec69f34@nixpkgs.nixlore.dev>
In-Reply-To: <504151@nixpkgs.nixlore.dev>
References: <504151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504151/commits/04ceaec69f34fe751290f3a0b0fed913d46baf5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turso/package.nix b/pkgs/by-name/tu/turso/package.nix
index 2b5e45919ee8..441ad48b5bab 100644
--- a/pkgs/by-name/tu/turso/package.nix
+++ b/pkgs/by-name/tu/turso/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "turso";
-  version = "0.4.0";
+  version = "0.6.0-pre.11";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-94ow9LUouifdE3ml2iyo72Y0nQSSLfnU5qnNHiJHqKw=";
+    hash = "sha256-yC7uwdkU2WF8ekZSGs+RufCE/5kjGbHL7c7yNtwT56s=";
   };
 
-  cargoHash = "sha256-c6PIrbRclU/l7wuhOIANBgCnRu2Y/UoUeZA/eg13KoA=";
+  cargoHash = "sha256-g8WRlUv+QOq6jxQq/d9SMQvnN1vR0jLq8yTaWVU0BYE=";
 
   cargoBuildFlags = [
     "-p"
