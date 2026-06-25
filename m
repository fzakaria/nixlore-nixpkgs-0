From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.fuzzywuzzy: enable __structuredAttrs
Date: Thu, 25 Jun 2026 11:32:35 +0000
Message-ID: <535254.patch.0359617a6a81@nixpkgs.nixlore.dev>
In-Reply-To: <535254@nixpkgs.nixlore.dev>
References: <535254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535254/commits/0359617a6a813b6273bbeb4d63d3f84979587fee
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fuzzywuzzy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
index b1a1508d7e44..03faeaf38a80 100644
--- a/pkgs/development/python-modules/fuzzywuzzy/default.nix
+++ b/pkgs/development/python-modules/fuzzywuzzy/default.nix
@@ -13,6 +13,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.18.0";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "fuzzywuzzy";
