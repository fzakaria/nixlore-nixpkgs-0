From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.energyid-webhooks: 0.0.16 -> 0.0.17
Date: Fri, 20 Nov 2026 22:19:49 +0000
Message-ID: <591037.patch.4a5ee843e8b1@nixpkgs.nixlore.dev>
In-Reply-To: <591037@nixpkgs.nixlore.dev>
References: <591037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591037/commits/4a5ee843e8b1a0111ad74995cf205d71c8a202aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/energyid-webhooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/energyid-webhooks/default.nix b/pkgs/development/python-modules/energyid-webhooks/default.nix
index 59d856ebc64f..7f5b8dbd5ec2 100644
--- a/pkgs/development/python-modules/energyid-webhooks/default.nix
+++ b/pkgs/development/python-modules/energyid-webhooks/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "energyid-webhooks";
-  version = "0.0.16";
+  version = "0.0.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnergieID";
     repo = "energyid-webhooks-py";
     tag = "v${version}";
-    hash = "sha256-5Oh9OLMVgAqVoGKtBYDL9BvKYEzqXySZChIDmllVaqo=";
+    hash = "sha256-tH+uAsL67/MZrjcAXtIyW6x9XBLa2SFyknpLaBIqPYA=";
   };
 
   build-system = [
