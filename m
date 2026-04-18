From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretalx: 2026.1.0 -> 2026.1.1
Date: Sat, 18 Apr 2026 15:42:48 +0000
Message-ID: <511176.patch.7adbbca8302b@nixpkgs.nixlore.dev>
In-Reply-To: <511176@nixpkgs.nixlore.dev>
References: <511176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511176/commits/7adbbca8302bb698e8c992782734785114f21d60
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.pretalx.org/changelog/v2026.1.1/
---
 pkgs/by-name/pr/pretalx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 9c934bb5a4e7..39fd066fcc0e 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -16,20 +16,20 @@ let
     };
   };
 
-  version = "2026.1.0";
+  version = "2026.1.1";
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx";
     tag = "v${version}";
-    hash = "sha256-oSqeqVQ/L6DBI2ZP0h+qz2QBB4evt7V99tLMTkXvAic=";
+    hash = "sha256-qkItCF7MOtJQ8NKdB9ImIRKP8g+dzjddElUC4RvLW+s=";
   };
 
   meta = {
     description = "Conference planning tool: CfP, scheduling, speaker management";
     mainProgram = "pretalx-manage";
     homepage = "https://github.com/pretalx/pretalx";
-    changelog = "https://docs.pretalx.org/changelog/#${version}";
+    changelog = "https://docs.pretalx.org/changelog/v${version}/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       hexa
