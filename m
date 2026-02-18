From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dwarf-fortress-packages.legends-browser: set pname and version
Date: Wed, 18 Feb 2026 08:45:04 +0000
Message-ID: <491676.patch.82ebaa56ff70@nixpkgs.nixlore.dev>
In-Reply-To: <491676@nixpkgs.nixlore.dev>
References: <491676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491676/commits/82ebaa56ff7069b18e20190b433dafdc19be966f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/legends-browser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/legends-browser/default.nix b/pkgs/games/dwarf-fortress/legends-browser/default.nix
index 7d7d70589db2..708e0d719cae 100644
--- a/pkgs/games/dwarf-fortress/legends-browser/default.nix
+++ b/pkgs/games/dwarf-fortress/legends-browser/default.nix
@@ -7,7 +7,6 @@
 }:
 
 let
-  name = "legends-browser-${version}";
   version = "1.19.2";
 
   jar = fetchurl {
@@ -29,7 +28,8 @@ let
 in
 
 buildEnv {
-  inherit name;
+  inherit version;
+  pname = "legends-browser";
   paths = [ script ];
 
   meta = {
