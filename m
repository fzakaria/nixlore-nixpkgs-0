From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] json-server: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:01 +0000
Message-ID: <502861.patch.f245d67015f9@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/f245d67015f98848ecfef87621cb70e57e1f78f8
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/json-server/package.nix b/pkgs/by-name/js/json-server/package.nix
index 01e8ed63c6e4..69db46ae0571 100644
--- a/pkgs/by-name/js/json-server/package.nix
+++ b/pkgs/by-name/js/json-server/package.nix
@@ -24,6 +24,6 @@ buildNpmPackage (finalAttrs: {
     description = "Get a full fake REST API with zero coding in less than 30 seconds";
     homepage = "https://github.com/typicode/json-server";
     license = lib.licenses.fairsource09;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
