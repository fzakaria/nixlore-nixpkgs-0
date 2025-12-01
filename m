From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerberus: 0-unstable-2025-11-24 -> 0-unstable-2025-11-26
Date: Mon, 01 Dec 2025 07:35:45 +0000
Message-ID: <466758.patch.f98e14f627d0@nixpkgs.nixlore.dev>
In-Reply-To: <466758@nixpkgs.nixlore.dev>
References: <466758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466758/commits/f98e14f627d05819904e587c16bc06dc2f8b8065
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cerberus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cerberus/package.nix b/pkgs/by-name/ce/cerberus/package.nix
index 44b819960dd2..6e588d63d961 100644
--- a/pkgs/by-name/ce/cerberus/package.nix
+++ b/pkgs/by-name/ce/cerberus/package.nix
@@ -12,13 +12,13 @@
 }:
 ocamlPackages.buildDunePackage rec {
   pname = "cerberus";
-  version = "0-unstable-2025-11-24";
+  version = "0-unstable-2025-11-26";
 
   src = fetchFromGitHub {
     owner = "rems-project";
     repo = "cerberus";
-    rev = "3946c7e757f338061c8e29079605424360d41cb3";
-    hash = "sha256-aYWoGugqIBS2jpRkepO54wjitMQoCVeFf3cMpCUyZVU=";
+    rev = "6d60ef25944ebcdab892158c949a8e05501557dc";
+    hash = "sha256-RucW01xuW5b6F9/O1OL99YJn3rSMCP7l7Cwjuv4PNIc=";
   };
 
   patches = [
