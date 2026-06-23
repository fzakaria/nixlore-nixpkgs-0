From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.victron-vrm: 0.1.11 -> 0.1.12
Date: Tue, 23 Jun 2026 10:33:38 +0000
Message-ID: <534540.patch.d0099e368694@nixpkgs.nixlore.dev>
In-Reply-To: <534540@nixpkgs.nixlore.dev>
References: <534540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534540/commits/d0099e368694bde7f889d6b237a181f24777e454
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/victron-vrm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-vrm/default.nix b/pkgs/development/python-modules/victron-vrm/default.nix
index 597fb0b22cca..737df70ea7b9 100644
--- a/pkgs/development/python-modules/victron-vrm/default.nix
+++ b/pkgs/development/python-modules/victron-vrm/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "victron-vrm";
-  version = "0.1.11";
+  version = "0.1.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KSoft-Si";
     repo = "vrm-client";
     tag = "v${version}";
-    hash = "sha256-t8YwoQzrcxX24xN2luvJLYaIZSoD3+guYETWeYE4tRw=";
+    hash = "sha256-In4yL5e6DZkP/8JeM1FhoMuhsqQ6uZE3fFLyfnLzgZQ=";
   };
 
   build-system = [ hatchling ];
