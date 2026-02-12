From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.osqp: add GaetanLepage to maintainers
Date: Thu, 12 Feb 2026 06:51:48 +0000
Message-ID: <489691.patch.0aeb9f4c12ee@nixpkgs.nixlore.dev>
In-Reply-To: <489691@nixpkgs.nixlore.dev>
References: <489691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489691/commits/0aeb9f4c12ee732599fa976e5d1b612fc5068c1e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osqp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
index ecfc519cdd9d..b5852c250ed5 100644
--- a/pkgs/development/python-modules/osqp/default.nix
+++ b/pkgs/development/python-modules/osqp/default.nix
@@ -109,6 +109,8 @@ buildPythonPackage (finalAttrs: {
     downloadPage = "https://github.com/oxfordcontrol/osqp-python/releases";
     changelog = "https://github.com/osqp/osqp-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+    ];
   };
 })
