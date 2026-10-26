From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.phx-class-registry: add debtquity as maintainer
Date: Mon, 26 Oct 2026 09:02:43 +0000
Message-ID: <579147.patch.aceec63db819@nixpkgs.nixlore.dev>
In-Reply-To: <579147@nixpkgs.nixlore.dev>
References: <579147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579147/commits/aceec63db81969b176c1be5ce1ae9e3d7b7e37f1
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* no maintainer, will adopt package
---
 .../development/python-modules/phx-class-registry/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index 5c0439fa0eec..fb65ce6c85b3 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage (finalAttrs: {
     description = "Factory and registry pattern for Python classes";
     homepage = "https://class-registry.readthedocs.io/en/latest/";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })
