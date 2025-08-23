From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioprometheus: unstable-2023-03-14 -> 22.5.0
Date: Sat, 23 Aug 2025 05:20:39 +0000
Message-ID: <436083.patch.6bea51e3ac55@nixpkgs.nixlore.dev>
In-Reply-To: <436083@nixpkgs.nixlore.dev>
References: <436083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436083/commits/6bea51e3ac55166046b34103e5ade58065960595
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioprometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioprometheus/default.nix b/pkgs/development/python-modules/aioprometheus/default.nix
index d1d429e484eb..a69eb6b7d5d2 100644
--- a/pkgs/development/python-modules/aioprometheus/default.nix
+++ b/pkgs/development/python-modules/aioprometheus/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "aioprometheus";
-  version = "unstable-2023-03-14";
+  version = "22.5.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
