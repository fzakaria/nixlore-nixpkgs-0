From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sasmodels: 1.0.12 -> 1.1.0b1
Date: Tue, 19 May 2026 13:57:37 +0000
Message-ID: <521950.patch.b4b63013929f@nixpkgs.nixlore.dev>
In-Reply-To: <521950@nixpkgs.nixlore.dev>
References: <521950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521950/commits/b4b63013929ffe997bca3dd719fc5ab83a64352c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sasmodels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
index 7518db80c662..caf2045fa0f4 100644
--- a/pkgs/development/python-modules/sasmodels/default.nix
+++ b/pkgs/development/python-modules/sasmodels/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "sasmodels";
-  version = "1.0.12";
+  version = "1.1.0b1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SasView";
     repo = "sasmodels";
     tag = "v${version}";
-    hash = "sha256-2AeFYFyK3jgJB/t4wMiHyKuKBD7CVLKl6cRSeICO+zQ=";
+    hash = "sha256-J+S4pCT5Ru8gXKkfLc/OeK+9frO1HSH9rx+OpNiuzBY=";
   };
 
   postPatch = ''
