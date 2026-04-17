From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] aligator: 0.18.0 -> 0.19.0
Date: Fri, 17 Apr 2026 23:40:23 +0000
Message-ID: <511037.patch.a9dffbe2dd2d@nixpkgs.nixlore.dev>
In-Reply-To: <511037@nixpkgs.nixlore.dev>
References: <511037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511037/commits/a9dffbe2dd2d313c31fcad0cb24e0b2505ff7d13
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Simple-Robotics/aligator/compare/v0.18.0...v0.19.0

Changelog: https://github.com/Simple-Robotics/aligator/blob/v0.19.0/CHANGELOG.md
---
 pkgs/by-name/al/aligator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 7905a26f7384..1a6aaf7da502 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aligator";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "Simple-Robotics";
     repo = "aligator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qdXZo7IvgcUFEJARwxpSaHJVRlZ6HdgRADPOiY3oCpk=";
+    hash = "sha256-8DO+lfM4mk4bA/IOEJlLaOp9snCUBHiw7RRcYEwJC7c=";
   };
 
   outputs = [
