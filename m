From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjolnir: 1.12.1 -> 2.0.2
Date: Sun, 15 Nov 2026 16:44:55 +0000
Message-ID: <588663.patch.aecbb06e130e@nixpkgs.nixlore.dev>
In-Reply-To: <588663@nixpkgs.nixlore.dev>
References: <588663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588663/commits/aecbb06e130e074f8dd598207d3edae102d5c456
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjolnir/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mj/mjolnir/package.nix b/pkgs/by-name/mj/mjolnir/package.nix
index 9e4de8b12a22..476f0cf11f27 100644
--- a/pkgs/by-name/mj/mjolnir/package.nix
+++ b/pkgs/by-name/mj/mjolnir/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mjolnir";
-  version = "1.12.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "mjolnir";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PWPtp1KVOBNH7lu99Yy3hmj8wGOZe+YKjPq/SyO7oLM=";
+    hash = "sha256-vn2/j8RfIK+K3ieWTuauN9Tnaw5FDs9h7PkDSD0E2b4=";
   };
 
   patches = [
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-M4gsuzSxKOIDPL4J2HnveRDjviB0RPBmLVYBlTVz788=";
+    hash = "sha256-pjvEPuo7dZktJ2vCO/VYxmIWrmZGPxIe0HYwrt5GIFQ=";
   };
 
   nativeBuildInputs = [
