From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] double-entry-generator: 2.15.0 -> 2.15.1
Date: Fri, 27 Mar 2026 03:59:46 +0000
Message-ID: <503945.patch.2f9c97904443@nixpkgs.nixlore.dev>
In-Reply-To: <503945@nixpkgs.nixlore.dev>
References: <503945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503945/commits/2f9c9790444325752d8daf9d999f79ed0ef7aec3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/double-entry-generator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/double-entry-generator/package.nix b/pkgs/by-name/do/double-entry-generator/package.nix
index 2b5d6246fdb9..14f7b4273d5c 100644
--- a/pkgs/by-name/do/double-entry-generator/package.nix
+++ b/pkgs/by-name/do/double-entry-generator/package.nix
@@ -6,11 +6,11 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "double-entry-generator";
-  version = "2.15.0";
+  version = "2.15.1";
   src = fetchFromGitHub {
     owner = "deb-sig";
     repo = "double-entry-generator";
-    hash = "sha256-w2OKKSsz9t/4+aKPWq04+Sk0lJbxYeVah+o00T5YWQM=";
+    hash = "sha256-lOV62FOqenL/vggYrR2vgKtSu5JSmDf3ofRS39co2fk=";
     rev = "v${finalAttrs.version}";
   };
 
