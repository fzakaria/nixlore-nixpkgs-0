From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyinfra: Add robsliwi as maintainer
Date: Fri, 17 Jul 2026 20:03:40 +0000
Message-ID: <543042.patch.29a3063e3bf1@nixpkgs.nixlore.dev>
In-Reply-To: <543042@nixpkgs.nixlore.dev>
References: <543042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543042/commits/29a3063e3bf16cae8e438b3b5df5b141d747b858
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinfra/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index 12fc72466a98..55893eabc8c3 100644
--- a/pkgs/development/python-modules/pyinfra/default.nix
+++ b/pkgs/development/python-modules/pyinfra/default.nix
@@ -88,7 +88,10 @@ buildPythonPackage (finalAttrs: {
     downloadPage = "https://pyinfra.com/Fizzadar/pyinfra/releases";
     changelog = "https://github.com/Fizzadar/pyinfra/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ totoroot ];
+    maintainers = with lib.maintainers; [
+      robsliwi
+      totoroot
+    ];
     mainProgram = "pyinfra";
   };
 })
