From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypubsub: 4.0.3 -> rel_3.4.2
Date: Wed, 27 Aug 2025 17:01:10 +0000
Message-ID: <437582.patch.3e2a8699ef9f@nixpkgs.nixlore.dev>
In-Reply-To: <437582@nixpkgs.nixlore.dev>
References: <437582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437582/commits/3e2a8699ef9f69be9746220dfa6cac84092724e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypubsub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
index 2bf879624a22..6c79793f2e29 100644
--- a/pkgs/development/python-modules/pypubsub/default.nix
+++ b/pkgs/development/python-modules/pypubsub/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "pypubsub";
-  version = "4.0.3";
+  version = "rel_3.4.2";
   format = "setuptools";
   disabled = isPy27;
 
