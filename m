From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pythran: 0.18.1 -> 0.19.0
Date: Wed, 30 Sep 2026 21:57:50 +0000
Message-ID: <568795.patch.fe80def47bcd@nixpkgs.nixlore.dev>
In-Reply-To: <568795@nixpkgs.nixlore.dev>
References: <568795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568795/commits/fe80def47bcd4944bd7980a3ccecf8a1c1e10cee
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythran/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
index b8c65d3151f1..011c23b13ffa 100644
--- a/pkgs/development/python-modules/pythran/default.nix
+++ b/pkgs/development/python-modules/pythran/default.nix
@@ -24,14 +24,14 @@ let
 in
 buildPythonPackage rec {
   pname = "pythran";
-  version = "0.18.1";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "serge-sans-paille";
     repo = "pythran";
     tag = version;
-    hash = "sha256-H13FGApWCgBLWOtoZ5yEIV4Z+KAOK3Xs4KFM4oLmKmk=";
+    hash = "sha256-+ZHp6cExAi1dFPS+LhNRyFCUhNeDdtAPSWRT5T03dcg=";
   };
 
   patches = [
