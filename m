From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slacky: 1.0.0 -> 1.2.0
Date: Thu, 05 Nov 2026 18:01:44 +0000
Message-ID: <583707.patch.8ca68c6a4dea@nixpkgs.nixlore.dev>
In-Reply-To: <583707@nixpkgs.nixlore.dev>
References: <583707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583707/commits/8ca68c6a4dead919c374f0a3b3c065b47910a333
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slacky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
index 59fab393f8d7..d4e9e0af1978 100644
--- a/pkgs/by-name/sl/slacky/package.nix
+++ b/pkgs/by-name/sl/slacky/package.nix
@@ -9,16 +9,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "slacky";
-  version = "1.0.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "andirsun";
     repo = "Slacky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tx4UbvQV05ITFxBB5SyFx+jvxc0jpIvpHJ+hpgUy0t4=";
+    hash = "sha256-35SEduiDVkEzORB/022N0Z00/p4Nnks7Cy/U8ND5t0I=";
   };
 
-  npmDepsHash = "sha256-UAnIaAh8UPciwrOP/06KQPj1sb/ItkByQKgJxGorNSw=";
+  npmDepsHash = "sha256-T1PONevawoBkMdt5qVUqDdvEn94nFuwkbw0rxMgOnx0=";
 
   npmPackFlags = [
     "--ignore-scripts"
