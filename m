From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgres-language-server: 0.26.0 -> 0.28.2
Date: Mon, 05 Oct 2026 11:43:41 +0000
Message-ID: <570482.patch.d7165c4987f0@nixpkgs.nixlore.dev>
In-Reply-To: <570482@nixpkgs.nixlore.dev>
References: <570482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570482/commits/d7165c4987f0c882a361d0c6aa029ab74355483f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgres-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/postgres-language-server/package.nix b/pkgs/by-name/po/postgres-language-server/package.nix
index 82040a13ba7a..26779eea3238 100644
--- a/pkgs/by-name/po/postgres-language-server/package.nix
+++ b/pkgs/by-name/po/postgres-language-server/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "postgres-language-server";
-  version = "0.26.0";
+  version = "0.28.2";
 
   src = fetchFromGitHub {
     owner = "supabase-community";
     repo = "postgres-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-i8wt9AYxEhqFAiayM4VSYPuAgjsYKG4D9FwEkTEC2fo=";
+    hash = "sha256-4TModHvd1Z33k0lGvdKmTQJ5eB+zLQpuFr6fgRIgPWo=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-E5bwaSQzGpK3tMPMkxp+Qp0KBmQmS4Ym6QKNF4xW/WA=";
+  cargoHash = "sha256-AReQq3QsbcNrL+lMG8yIHWazASmqTIIRoxCI1UAp7+Y=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
