From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opensimplex: 0.4.3 -> 0.4.5
Date: Thu, 28 Aug 2025 21:32:24 +0000
Message-ID: <438037.patch.55d4a165dff3@nixpkgs.nixlore.dev>
In-Reply-To: <438037@nixpkgs.nixlore.dev>
References: <438037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438037/commits/55d4a165dff3ef9e827f76b6faa49fcf7cf7a1f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensimplex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opensimplex/default.nix b/pkgs/development/python-modules/opensimplex/default.nix
index 488f44902587..4ba6ade2be18 100644
--- a/pkgs/development/python-modules/opensimplex/default.nix
+++ b/pkgs/development/python-modules/opensimplex/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "opensimplex";
-  version = "0.4.3";
+  version = "0.4.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "lmas";
     repo = "opensimplex";
     rev = "v${version}";
-    sha256 = "C/MTKTHjxMsOgzuXvokw039Kv6N/PgBoOqKleWPLpw0=";
+    sha256 = "sha256-pxPak0H6Rh9KwhIsrnMvBFm1uF5XKb4B3H9cN6DM0g4=";
   };
 
   propagatedBuildInputs = [ numpy ];
