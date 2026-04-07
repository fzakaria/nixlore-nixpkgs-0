From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tessie-api: 0.1.2 -> 0.1.3
Date: Tue, 07 Apr 2026 16:40:54 +0000
Message-ID: <507656.patch.9515671ddd21@nixpkgs.nixlore.dev>
In-Reply-To: <507656@nixpkgs.nixlore.dev>
References: <507656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507656/commits/9515671ddd2171c9e1a5e6db4a4a4d6ea3261118
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tessie-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tessie-api/default.nix b/pkgs/development/python-modules/tessie-api/default.nix
index 1b501356520f..dbe80af65752 100644
--- a/pkgs/development/python-modules/tessie-api/default.nix
+++ b/pkgs/development/python-modules/tessie-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "tessie-api";
-  version = "0.1.2";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andrewgierens";
     repo = "tessie_python_api";
     tag = version;
-    hash = "sha256-uY52SSG2u4lcX9X7Ql/pn31uOwpqIy3kkuLMvsFBA3s=";
+    hash = "sha256-Ia5J7dGbcfEa6rEKyJzEnzVnMC3HyI7l5g20v7d7Gjo=";
   };
 
   build-system = [ hatchling ];
