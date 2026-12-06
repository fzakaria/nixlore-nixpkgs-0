From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-backup: 0.68.0 -> 0.69.1
Date: Sun, 06 Dec 2026 01:35:31 +0000
Message-ID: <598165.patch.b58019b4120b@nixpkgs.nixlore.dev>
In-Reply-To: <598165@nixpkgs.nixlore.dev>
References: <598165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598165/commits/b58019b4120b0d655bc5b48943800c27c2e61724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-backup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-backup/package.nix b/pkgs/by-name/gi/github-backup/package.nix
index 2554440992b4..fa38df9f6bef 100644
--- a/pkgs/by-name/gi/github-backup/package.nix
+++ b/pkgs/by-name/gi/github-backup/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "github-backup";
-  version = "0.68.0";
+  version = "0.69.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "josegonzalez";
     repo = "python-github-backup";
     tag = finalAttrs.version;
-    hash = "sha256-Da6OtNhw0vj+eVBAa4acv82fvJsUXM6AGLjQqjdYRrQ=";
+    hash = "sha256-T2V3RPWHF9Naew0HZ1h/Xze3oYyu16TwybIkxNTGsxE=";
   };
 
   build-system = with python3Packages; [
