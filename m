From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cloudpickle: added Filippo-Galli as mantainer
Date: Thu, 19 Nov 2026 14:59:15 +0000
Message-ID: <590487.patch.82b31e97ffe3@nixpkgs.nixlore.dev>
In-Reply-To: <590487@nixpkgs.nixlore.dev>
References: <590487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590487/commits/82b31e97ffe385ed1dcb7b42ff9136dc1443bd47
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudpickle/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cloudpickle/default.nix b/pkgs/development/python-modules/cloudpickle/default.nix
index 048aca02e856..9905acef56e2 100644
--- a/pkgs/development/python-modules/cloudpickle/default.nix
+++ b/pkgs/development/python-modules/cloudpickle/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
     description = "Extended pickling support for Python objects";
     homepage = "https://github.com/cloudpipe/cloudpickle";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = [
+      lib.maintainers.Filippo-Galli
+    ];
   };
 }
