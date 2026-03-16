From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lexbor: 2.6.0-unstable-2025-11-24 -> 2.6.0-unstable-2026-03-04
Date: Mon, 16 Mar 2026 16:05:49 +0000
Message-ID: <500440.patch.8855785e1976@nixpkgs.nixlore.dev>
In-Reply-To: <500440@nixpkgs.nixlore.dev>
References: <500440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500440/commits/8855785e197684e2db07d0dda80e9032da9ac326
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexbor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
index ff67447363f2..a9fba155522a 100644
--- a/pkgs/by-name/le/lexbor/package.nix
+++ b/pkgs/by-name/le/lexbor/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lexbor";
-  version = "2.6.0-unstable-2025-11-24";
+  version = "2.6.0-unstable-2026-03-04";
 
   src = fetchFromGitHub {
     owner = "lexbor";
     repo = "lexbor";
-    rev = "7d726f1bed2f489e79751496c584304e6859ee1b";
-    hash = "sha256-vLP/YJWu1Z2kiT0sFLcMPjzMJHJe457oyPTIsxafTfc=";
+    rev = "e82094607d345c639184e775d4b3ecbb2503b739";
+    hash = "sha256-4zEfUME9PIg6fu2BV5HKQwXdSICm51sUsS7kYoC/ghI=";
   };
 
   nativeBuildInputs = [
