From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.archspec: 0.2.5 -> 0.2.9
Date: Fri, 22 May 2026 16:41:25 +0000
Message-ID: <523082.patch.e9f9d4459759@nixpkgs.nixlore.dev>
In-Reply-To: <523082@nixpkgs.nixlore.dev>
References: <523082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523082/commits/e9f9d44597595b8e3fd35d984714b9f2553fa74e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/archspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/archspec/default.nix b/pkgs/development/python-modules/archspec/default.nix
index f12992324371..4ef534125fcf 100644
--- a/pkgs/development/python-modules/archspec/default.nix
+++ b/pkgs/development/python-modules/archspec/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "archspec";
-  version = "0.2.5";
+  version = "0.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     repo = "archspec";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-BfjFNwfNyT/da0Z5/bBdbv+RT8lqM0s2q64cz79vuF0=";
+    hash = "sha256-sVyKShBbqS2hGIrKJWQW2Gp5u93PsVak/wgRiBdEi1M=";
   };
 
   build-system = [ poetry-core ];
