From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hns: 1.0.8 -> 1.1.0
Date: Tue, 28 Jul 2026 15:42:00 +0000
Message-ID: <546734.patch.47b9b1db8290@nixpkgs.nixlore.dev>
In-Reply-To: <546734@nixpkgs.nixlore.dev>
References: <546734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546734/commits/47b9b1db8290040669fb992f6eb5f2446b058959
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hn/hns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hn/hns/package.nix b/pkgs/by-name/hn/hns/package.nix
index a017974fb113..4b5450a45183 100644
--- a/pkgs/by-name/hn/hns/package.nix
+++ b/pkgs/by-name/hn/hns/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "hns";
-  version = "1.0.8";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "primaprashant";
     repo = "hns";
     tag = finalAttrs.version;
-    hash = "sha256-VO9EX8aIudijAyzTH9cXIa1magN+wkIE0lsP+DGl8hw=";
+    hash = "sha256-A+vURHq6yqZqR6epYaABDu2w0LBC6nMAU1KZsAZZNrM=";
   };
 
   build-system = [
