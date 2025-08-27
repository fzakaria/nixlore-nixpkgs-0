From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.muscima: unstable-2023-04-26 -> 0.0.1
Date: Wed, 27 Aug 2025 02:28:27 +0000
Message-ID: <437363.patch.154649ee14d4@nixpkgs.nixlore.dev>
In-Reply-To: <437363@nixpkgs.nixlore.dev>
References: <437363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437363/commits/154649ee14d442fbef1da971db09371c61165274
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/muscima/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/muscima/default.nix b/pkgs/development/python-modules/muscima/default.nix
index 03bdd1989b52..aff7ebb867af 100644
--- a/pkgs/development/python-modules/muscima/default.nix
+++ b/pkgs/development/python-modules/muscima/default.nix
@@ -15,7 +15,7 @@ let
 in
 buildPythonPackage {
   pname = "muscima";
-  version = "unstable-2023-04-26";
+  version = "0.0.1";
 
   src = fetchFromGitHub {
     owner = "hajicj";
