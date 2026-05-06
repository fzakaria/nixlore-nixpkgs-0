From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.retryhttp: 1.3.1 -> 1.4.0
Date: Wed, 06 May 2026 13:45:54 +0000
Message-ID: <517314.patch.ecec64199116@nixpkgs.nixlore.dev>
In-Reply-To: <517314@nixpkgs.nixlore.dev>
References: <517314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517314/commits/ecec641991166650d6b88d48524450bfdfe10c46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/retryhttp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/retryhttp/default.nix b/pkgs/development/python-modules/retryhttp/default.nix
index 872bdd24c2db..649d67e0218f 100644
--- a/pkgs/development/python-modules/retryhttp/default.nix
+++ b/pkgs/development/python-modules/retryhttp/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "retryhttp";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "austind";
     repo = "retryhttp";
     tag = "release/v${version}";
-    hash = "sha256-Jz073CTeIfPjcOQUGdb6/Q5OfEXZW5hTiEPKrfAK0Gg=";
+    hash = "sha256-wUz5cC8O//TqlalDoF1KtUCqONnfCShFv3hU4k4fzuM=";
   };
 
   build-system = [
