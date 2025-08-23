From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quantulum3: 0.9.0 -> 0.9.2
Date: Sat, 23 Aug 2025 11:31:24 +0000
Message-ID: <436172.patch.643aed3c057d@nixpkgs.nixlore.dev>
In-Reply-To: <436172@nixpkgs.nixlore.dev>
References: <436172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436172/commits/643aed3c057dd6757987a7d10c0368aec8c22032
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantulum3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/quantulum3/default.nix b/pkgs/development/python-modules/quantulum3/default.nix
index 85e17eaf53c8..1f6605719a4b 100644
--- a/pkgs/development/python-modules/quantulum3/default.nix
+++ b/pkgs/development/python-modules/quantulum3/default.nix
@@ -16,7 +16,7 @@
 }:
 let
   pname = "quantulum3";
-  version = "0.9.0";
+  version = "0.9.2";
 in
 buildPythonPackage {
   inherit version pname;
