From: "Sameer Abbas" <sssameerabbasshirazi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unimatrix: 0-unstable-2023-04-25 -> 0-unstable-2026-05-20
Date: Thu, 06 Aug 2026 18:53:38 +0000
Message-ID: <549956.patch.129fc8dad684@nixpkgs.nixlore.dev>
In-Reply-To: <549956@nixpkgs.nixlore.dev>
References: <549956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549956/commits/129fc8dad6844b5c725e2078095434227e336f68
X-GitHub-Login: MSameerAbbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes Python 3.12+ invalid escape SyntaxWarning (upstream #56 / #60).
Also picks up Glagolitic character sets and other upstream updates.

https://github.com/will8211/unimatrix/pull/60

Assisted-by: Cursor (Grok 4.5)
---
 pkgs/by-name/un/unimatrix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
index 4059dbab5cdb..c1f3517fd014 100644
--- a/pkgs/by-name/un/unimatrix/package.nix
+++ b/pkgs/by-name/un/unimatrix/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "unimatrix";
-  version = "0-unstable-2023-04-25";
+  version = "0-unstable-2026-05-20";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "will8211";
     repo = "unimatrix";
-    rev = "65793c237553bf657af2f2248d2a2dc84169f5c4";
-    hash = "sha256-fiaVEc0rtZarUQlUwe1V817qWRx4LnUyRD/j2vWX5NM=";
+    rev = "dff519f972103f91384f360f270614184de8aa92";
+    hash = "sha256-g5/Hrk/coq8d7pNwE5juMQhxYSZBXwlGbqikiI9eGvg=";
   };
 
   installPhase = ''
