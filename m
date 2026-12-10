From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] python3Packages.bluezero: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:56 +0000
Message-ID: <600188.patch.f3cf437b469f@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/f3cf437b469f3c8ec9d63878bb8e1d358b92f7cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 53301ab2b90c959f159b423354048681e258d141)
---
 pkgs/development/python-modules/bluezero/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bluezero/default.nix b/pkgs/development/python-modules/bluezero/default.nix
index 819ad804c017..771257bc1868 100644
--- a/pkgs/development/python-modules/bluezero/default.nix
+++ b/pkgs/development/python-modules/bluezero/default.nix
@@ -48,6 +48,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/ukBaz/python-bluezero";
     changelog = "https://github.com/ukBaz/python-bluezero/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
   };
 })
