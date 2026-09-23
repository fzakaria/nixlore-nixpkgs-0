From: "gregory langlais" <_@gregorylanglais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paq: add gregl83 as maintainer
Date: Wed, 23 Sep 2026 23:22:19 +0000
Message-ID: <566352.patch.e20afc048e01@nixpkgs.nixlore.dev>
In-Reply-To: <566352@nixpkgs.nixlore.dev>
References: <566352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566352/commits/e20afc048e0121de5a4259dd66443e138f34c44b
X-GitHub-Login: gregl83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paq/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paq/package.nix b/pkgs/by-name/pa/paq/package.nix
index b0ea3853eb73..ef8ce99cabe8 100644
--- a/pkgs/by-name/pa/paq/package.nix
+++ b/pkgs/by-name/pa/paq/package.nix
@@ -29,7 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/gregl83/paq";
     changelog = "https://github.com/gregl83/paq/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lafrenierejm ];
+    maintainers = with lib.maintainers; [
+      gregl83
+      lafrenierejm
+    ];
     mainProgram = "paq";
   };
 })
