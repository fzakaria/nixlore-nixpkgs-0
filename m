From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pytest-check: add sarahec as maintainer
Date: Thu, 26 Nov 2026 00:12:37 +0000
Message-ID: <593358.patch.0dc7c2755842@nixpkgs.nixlore.dev>
In-Reply-To: <593358@nixpkgs.nixlore.dev>
References: <593358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593358/commits/0dc7c2755842cfac5a152ad9e80549c133ce3c79
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f43c0540f4927e128cb279f76dd6020477195484)
---
 pkgs/development/python-modules/pytest-check/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
index f62168c4bbb1..0798387667ad 100644
--- a/pkgs/development/python-modules/pytest-check/default.nix
+++ b/pkgs/development/python-modules/pytest-check/default.nix
@@ -31,6 +31,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/okken/pytest-check";
     changelog = "https://github.com/okken/pytest-check/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ flokli ];
+    maintainers = with lib.maintainers; [
+      flokli
+      sarahec
+    ];
   };
 })
