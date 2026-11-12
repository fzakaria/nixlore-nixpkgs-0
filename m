From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rebulk: 6.0.1 -> 6.0.3
Date: Thu, 12 Nov 2026 07:17:26 +0000
Message-ID: <587054.patch.2ccd52ee3668@nixpkgs.nixlore.dev>
In-Reply-To: <587054@nixpkgs.nixlore.dev>
References: <587054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587054/commits/2ccd52ee3668727388f2a29b239e04a44ed37e15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rebulk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rebulk/default.nix b/pkgs/development/python-modules/rebulk/default.nix
index 9bb070eda827..136452caeb78 100644
--- a/pkgs/development/python-modules/rebulk/default.nix
+++ b/pkgs/development/python-modules/rebulk/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rebulk";
-  version = "6.0.1";
+  version = "6.0.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-1t8MjIluFgCHxpgfN3DtUT7Jc6n0BmueSwYU6wi6DOE=";
+    hash = "sha256-J57gK7g9a5wr0aVIBe8Nsw4HIdDHZT/lnEVltH4qCAA=";
   };
 
   postPatch = ''
