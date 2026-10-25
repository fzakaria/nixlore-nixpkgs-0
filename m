From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonata: 1.7.3 -> 1.7.4
Date: Sun, 25 Oct 2026 11:45:07 +0000
Message-ID: <578762.patch.26b9255b269e@nixpkgs.nixlore.dev>
In-Reply-To: <578762@nixpkgs.nixlore.dev>
References: <578762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578762/commits/26b9255b269e2076df37f824b5713af6e951e83b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sonata/package.nix b/pkgs/by-name/so/sonata/package.nix
index 5200dcc04c02..36db2a5fed7b 100644
--- a/pkgs/by-name/so/sonata/package.nix
+++ b/pkgs/by-name/so/sonata/package.nix
@@ -23,14 +23,14 @@ let
 in
 buildPythonApplication (finalAttrs: {
   pname = "sonata";
-  version = "1.7.3";
+  version = "1.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "multani";
     repo = "sonata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eyB+DHcAg1nYjE415VjpPnqZC9embYRhnwXhN2ZVN0o=";
+    hash = "sha256-x+67VCXQOQhyXP88r1WVQmvGNhw1bLFLjip/ZyLY2RQ=";
   };
 
   nativeBuildInputs = [
