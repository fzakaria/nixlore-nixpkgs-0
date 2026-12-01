From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odin: dev-2026-11a -> dev-2026-12
Date: Tue, 01 Dec 2026 12:11:38 +0000
Message-ID: <596083.patch.623b83e712ba@nixpkgs.nixlore.dev>
In-Reply-To: <596083@nixpkgs.nixlore.dev>
References: <596083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596083/commits/623b83e712ba08018086f8dacf02862c01764564
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 4fe772cee451..1cac7348450b 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
-  version = "dev-2026-11a";
+  version = "dev-2026-12";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
     tag = finalAttrs.version;
-    hash = "sha256-LzvPcA6CA0p9DZi1cuFUizDPkVODMZ0OC9/y+NAO0Kc=";
+    hash = "sha256-vtEJDHyL4KaWIBpb34ASsuxYTCMrytqBqAgBq4C8IRc=";
   };
 
   patches = [
