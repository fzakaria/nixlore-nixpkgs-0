From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faraday-cli: 2.3.0 -> 2.4.0
Date: Sun, 29 Nov 2026 14:06:55 +0000
Message-ID: <595046.patch.5715b543a9d1@nixpkgs.nixlore.dev>
In-Reply-To: <595046@nixpkgs.nixlore.dev>
References: <595046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595046/commits/5715b543a9d1845f411e22205fe32154bc85bbba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faraday-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faraday-cli/package.nix b/pkgs/by-name/fa/faraday-cli/package.nix
index 24dbe6bc508b..07c39a7aa0ee 100644
--- a/pkgs/by-name/fa/faraday-cli/package.nix
+++ b/pkgs/by-name/fa/faraday-cli/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "faraday-cli";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "infobyte";
     repo = "faraday-cli";
     tag = finalAttrs.version;
-    hash = "sha256-6yVKWVzLaWlD4ZrYBhjjimp4xgkaVzzLFC51IHhvBzU=";
+    hash = "sha256-c3WwHbl7+1/Zxi/eyOr4Es+ne/qpDK9yoezSG6vdMxo=";
   };
 
   pythonRelaxDeps = [
