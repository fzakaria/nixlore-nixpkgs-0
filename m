From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radar: 1.21.0 -> 1.23.1
Date: Tue, 08 Dec 2026 11:03:07 +0000
Message-ID: <599190.patch.688d20996dc0@nixpkgs.nixlore.dev>
In-Reply-To: <599190@nixpkgs.nixlore.dev>
References: <599190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599190/commits/688d20996dc0df700189ddeda2012241a4d599da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radar/package.nix b/pkgs/by-name/ra/radar/package.nix
index 703f013a0679..80e2567d4ccf 100644
--- a/pkgs/by-name/ra/radar/package.nix
+++ b/pkgs/by-name/ra/radar/package.nix
@@ -9,20 +9,20 @@
   nix-update-script,
 }:
 let
-  version = "1.21.0";
+  version = "1.23.1";
 
   src = fetchFromGitHub {
     owner = "skyhook-io";
     repo = "radar";
     tag = "v${version}";
-    hash = "sha256-ph5BlKowY4KFs7sbr41UoJKkVb7AbftdGE8uGYaJk2s=";
+    hash = "sha256-TadriOlpiZZHiZHb9qcM01apC6nB4xjjxKL7xepj3Lc=";
   };
 
   frontend = buildNpmPackage {
     pname = "radar-web";
     inherit version src;
 
-    npmDepsHash = "sha256-rjYw5mveqCmxUoce4d/6gt3q9AlSxeSGpjuHsaWGAdk=";
+    npmDepsHash = "sha256-NXNvqHpzN5jNHQHKeSYvXWdi+qK+XwXvslbXJiMdjmo=";
     npmDepsFetcherVersion = 2;
 
     npmWorkspace = "web";
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-GsOiggDPrTkDfh7JOmzTRr0oEigUSbH7WKPY5VVH8gU=";
+  vendorHash = "sha256-Gz6k3iDEcAUPFE7lMQhBKRnjKVrMRoQFKWsh1N3ojj4=";
 
   subPackages = [ "cmd/explorer" ];
 
