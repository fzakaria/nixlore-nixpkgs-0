From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.parsnip-cif: add debtquity as maintainer
Date: Mon, 26 Oct 2026 20:35:31 +0000
Message-ID: <579385.patch.e57c4a52cbc0@nixpkgs.nixlore.dev>
In-Reply-To: <579385@nixpkgs.nixlore.dev>
References: <579385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579385/commits/e57c4a52cbc0ab1f38e4d332d999f6508c216c13
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsnip-cif/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/parsnip-cif/default.nix b/pkgs/development/python-modules/parsnip-cif/default.nix
index 71da78d62968..fc5b2e2f3be2 100644
--- a/pkgs/development/python-modules/parsnip-cif/default.nix
+++ b/pkgs/development/python-modules/parsnip-cif/default.nix
@@ -80,6 +80,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/glotzerlab/parsnip";
     changelog = "https://github.com/glotzerlab/parsnip/blob/${finalAttrs.src.tag}/changelog.rst";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ doronbehar ];
+    maintainers = with lib.maintainers; [
+      doronbehar
+      debtquity
+    ];
   };
 })
