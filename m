From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.adaptix: add tomasrivera as maintainer
Date: Wed, 12 Aug 2026 10:06:54 +0000
Message-ID: <551811.patch.c09f0661fc1b@nixpkgs.nixlore.dev>
In-Reply-To: <551811@nixpkgs.nixlore.dev>
References: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811/commits/c09f0661fc1b29ff574df46e8d387223b7763de5
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adaptix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/adaptix/default.nix b/pkgs/development/python-modules/adaptix/default.nix
index 56163e92e206..f5718c4edc23 100644
--- a/pkgs/development/python-modules/adaptix/default.nix
+++ b/pkgs/development/python-modules/adaptix/default.nix
@@ -59,6 +59,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/reagento/adaptix";
     changelog = "https://github.com/reagento/adaptix/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tomasrivera ];
   };
 })
