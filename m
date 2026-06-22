From: "Richard Hajek" <richard.m.hajek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-station-14-launcher: migrate over to Space-Wizards-Federation repo
Date: Mon, 22 Jun 2026 18:25:52 +0000
Message-ID: <534335.patch.343e6e1f5f01@nixpkgs.nixlore.dev>
In-Reply-To: <534335@nixpkgs.nixlore.dev>
References: <534335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534335/commits/343e6e1f5f0183f1b825cd8bdff9b5505971a69e
X-GitHub-Login: richard-hajek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/space-station-14-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index e318204281be..d86a8dabe4e3 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -39,7 +39,7 @@
 }:
 let
   pname = "space-station-14-launcher";
-  version = "0.38.0";
+  version = "0.38.1.0";
 in
 buildDotnetModule rec {
   inherit pname;
@@ -49,10 +49,10 @@ buildDotnetModule rec {
   name = "${pname}-${version}";
 
   src = fetchFromGitHub {
-    owner = "space-wizards";
+    owner = "Space-Wizards-Federation";
     repo = "SS14.Launcher";
     tag = "v${version}";
-    hash = "sha256-/FPNCNDC09NMg1bTSZHNFfzabxYQ2FhV1t6Ire9WBtg=";
+    hash = "sha256-QdSgDLPsoNcipwg2ZwkptF7N+TVbbpQzIBkXPE51brM=";
     fetchSubmodules = true;
   };
 
