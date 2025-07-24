From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openasar: 0-unstable-2025-07-14 -> 0-unstable-2025-07-15
Date: Thu, 24 Jul 2025 06:18:00 +0000
Message-ID: <427973.patch.f88174c150d7@nixpkgs.nixlore.dev>
In-Reply-To: <427973@nixpkgs.nixlore.dev>
References: <427973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427973/commits/f88174c150d763e617357f35924253a95d494ab3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f01cd23d26d9638534c382f4672813caeda666c1)
---
 pkgs/by-name/op/openasar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index d17c378fabb2..fb9a69acdb16 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openasar";
-  version = "0-unstable-2025-07-14";
+  version = "0-unstable-2025-07-15";
 
   src = fetchFromGitHub {
     owner = "GooseMod";
     repo = "OpenAsar";
-    rev = "e6991e30910b4019bff1ad6e1934534ad546831e";
-    hash = "sha256-COz3X2sYSYnd436pOjiHgpYxQbn6hRCo8AefPzv5hTs=";
+    rev = "92abbb0e3efc39e553fd24e9125c42cdba1318ec";
+    hash = "sha256-9PTseQdQ6YbeuBbcBnPr+OXP5wNYDJgv8s9sn8hGSgk=";
   };
 
   postPatch = ''
