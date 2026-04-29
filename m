From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gerbonara: 1.6.2 -> 1.6.3
Date: Wed, 29 Apr 2026 14:01:41 +0000
Message-ID: <514740.patch.90f01c9cfda4@nixpkgs.nixlore.dev>
In-Reply-To: <514740@nixpkgs.nixlore.dev>
References: <514740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514740/commits/90f01c9cfda4df42bcaef4bb32d928137cdc7255
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gerbonara/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gerbonara/default.nix b/pkgs/development/python-modules/gerbonara/default.nix
index f858980e5b76..7306fb50dade 100644
--- a/pkgs/development/python-modules/gerbonara/default.nix
+++ b/pkgs/development/python-modules/gerbonara/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "gerbonara";
-  version = "1.6.2";
+  version = "1.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "gerbonara";
     tag = "v${version}";
-    hash = "sha256-fT13JMoOvKMxdHoagZAmIsGhU3M1S4bEmKUHae+EJcI=";
+    hash = "sha256-XWxYgnzvebO+iTL6idWyX+j7bsyvNkWdKDEuqsU/p4w=";
   };
 
   build-system = [ uv-build ];
