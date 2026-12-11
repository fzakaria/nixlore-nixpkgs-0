From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htgettoken: 2.6 -> 2.7
Date: Fri, 11 Dec 2026 10:00:52 +0000
Message-ID: <600721.patch.1de15e8386ca@nixpkgs.nixlore.dev>
In-Reply-To: <600721@nixpkgs.nixlore.dev>
References: <600721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600721/commits/1de15e8386ca5b7f9049e0838ea2d86d58cb8ed5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211100052.gF8bw4lKbBboIWh2JOz_pI3f0LVAQ1UBYFuWZrNxsOo@z>

---
 pkgs/by-name/ht/htgettoken/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htgettoken/package.nix b/pkgs/by-name/ht/htgettoken/package.nix
index 2827257ff15a..bbc8c3930ea9 100644
--- a/pkgs/by-name/ht/htgettoken/package.nix
+++ b/pkgs/by-name/ht/htgettoken/package.nix
@@ -13,14 +13,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "htgettoken";
-  version = "2.6";
+  version = "2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fermitools";
     repo = "htgettoken";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jHKKTnFZ+6LHaB61wi5+Ht6ZHrE4dDqADIMfGWI47oM=";
+    hash = "sha256-dlTxfAkVfYv5AfD0z32AtB+d8FzL7hAQFARjnsmEGmY=";
   };
 
   build-system = with python3.pkgs; [
