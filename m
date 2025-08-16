From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.extract-msg: update disabled
Date: Sat, 16 Aug 2025 21:21:45 +0000
Message-ID: <434322.patch.5c0a5bf0490c@nixpkgs.nixlore.dev>
In-Reply-To: <434322@nixpkgs.nixlore.dev>
References: <434322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434322/commits/5c0a5bf0490cd11e7874278c5f8036a4992c685c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extract-msg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
index bc02340896b0..7e9f4cd1d098 100644
--- a/pkgs/development/python-modules/extract-msg/default.nix
+++ b/pkgs/development/python-modules/extract-msg/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   version = "0.55.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "TeamMsgExtractor";
