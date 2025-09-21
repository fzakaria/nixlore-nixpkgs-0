From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hanzidentifier: 1.2.0 -> 1.3.0
Date: Sun, 21 Sep 2025 22:02:30 +0000
Message-ID: <445079.patch.b9d5ec786f46@nixpkgs.nixlore.dev>
In-Reply-To: <445079@nixpkgs.nixlore.dev>
References: <445079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445079/commits/b9d5ec786f4634a15c9e90a77d87eedc923c5a47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hanzidentifier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hanzidentifier/default.nix b/pkgs/development/python-modules/hanzidentifier/default.nix
index 2b425f81a485..be32acc7562e 100644
--- a/pkgs/development/python-modules/hanzidentifier/default.nix
+++ b/pkgs/development/python-modules/hanzidentifier/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "hanzidentifier";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tsroten";
     repo = "hanzidentifier";
     tag = "v${version}";
-    hash = "sha256-TVS21zy5UR+tGgVRB6eUguy2PGgruxbc+QR0DYUWl4w=";
+    hash = "sha256-SXIMk5Pr2jqoWOjKfVVhe6fHdbh3j+5Lnlru7St8bgA=";
   };
 
   build-system = [ hatchling ];
