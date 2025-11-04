From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torcheval: 0.0.7 -> 0.0.6
Date: Tue, 04 Nov 2025 20:16:59 +0000
Message-ID: <458581.patch.096db742bcca@nixpkgs.nixlore.dev>
In-Reply-To: <458581@nixpkgs.nixlore.dev>
References: <458581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458581/commits/096db742bcca0e057c4016cc6ac5cfab6fd70754
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torcheval/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
index 8dcc5f6bbe2f..663ade5c4561 100644
--- a/pkgs/development/python-modules/torcheval/default.nix
+++ b/pkgs/development/python-modules/torcheval/default.nix
@@ -11,7 +11,7 @@
 }:
 let
   pname = "torcheval";
-  version = "0.0.7";
+  version = "0.0.6";
 in
 buildPythonPackage {
   inherit pname version;
