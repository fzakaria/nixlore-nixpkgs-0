From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.enamlx: 0.6.4 -> 0.6.6
Date: Fri, 20 Nov 2026 22:28:12 +0000
Message-ID: <591042.patch.1e664e078275@nixpkgs.nixlore.dev>
In-Reply-To: <591042@nixpkgs.nixlore.dev>
References: <591042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591042/commits/1e664e0782759240affed970127703f068016f37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/enamlx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/enamlx/default.nix b/pkgs/development/python-modules/enamlx/default.nix
index c694361e8db6..3db178086f9a 100644
--- a/pkgs/development/python-modules/enamlx/default.nix
+++ b/pkgs/development/python-modules/enamlx/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "enamlx";
-  version = "0.6.4";
+  version = "0.6.6";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "frmdstryr";
     repo = "enamlx";
     tag = "v${version}";
-    hash = "sha256-C3/G0bnu1EQh0elqdrpCwkFPZU4qmkUX7WRSRK9nkM4=";
+    hash = "sha256-Yi81Vmt+owhPEhoNx5W1XozWldDpurFCsQyCT+Kv+fI=";
   };
 
   propagatedBuildInputs = [
