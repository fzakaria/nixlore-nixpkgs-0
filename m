From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarlint-ls: remove unused pcre dependency
Date: Sun, 26 Jul 2026 08:40:10 +0000
Message-ID: <545879.patch.f3f975fe214f@nixpkgs.nixlore.dev>
In-Reply-To: <545879@nixpkgs.nixlore.dev>
References: <545879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545879/commits/f3f975fe214f5102fc92ee98c2f74089543d3a9b
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarlint-ls/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
index 39ea7036576b..5996a3d33bcb 100644
--- a/pkgs/by-name/so/sonarlint-ls/package.nix
+++ b/pkgs/by-name/so/sonarlint-ls/package.nix
@@ -7,7 +7,6 @@
   makeWrapper,
   writeShellApplication,
   curl,
-  pcre,
   common-updater-scripts,
   jq,
   gnused,
@@ -73,7 +72,6 @@ maven.buildMavenPackage rec {
       name = "update-${pname}";
       runtimeInputs = [
         curl
-        pcre
         common-updater-scripts
         jq
         gnused
