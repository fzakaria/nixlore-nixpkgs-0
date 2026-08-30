From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ua-parser-rs: migrate to pyproject
Date: Sun, 30 Aug 2026 08:31:55 +0000
Message-ID: <557930.patch.d68e24e48acd@nixpkgs.nixlore.dev>
In-Reply-To: <557930@nixpkgs.nixlore.dev>
References: <557930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557930/commits/d68e24e48acd13e1c2f69f7189b76cd3770883b2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ua-parser-rs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ua-parser-rs/default.nix b/pkgs/development/python-modules/ua-parser-rs/default.nix
index 9f1d8b4ba7d9..c344f76ea276 100644
--- a/pkgs/development/python-modules/ua-parser-rs/default.nix
+++ b/pkgs/development/python-modules/ua-parser-rs/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "ua-parser-rs";
   version = "0.1.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ua-parser";
