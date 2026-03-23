From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] gramma: remove me from maintainers
Date: Mon, 23 Mar 2026 23:44:55 +0000
Message-ID: <502861.patch.66563bb9c7b2@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/66563bb9c7b28bb5cd6f8296bdddd27c19ea05a0
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gramma/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gramma/package.nix b/pkgs/by-name/gr/gramma/package.nix
index e8b4f46bcf13..83e9713648ab 100644
--- a/pkgs/by-name/gr/gramma/package.nix
+++ b/pkgs/by-name/gr/gramma/package.nix
@@ -45,6 +45,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://github.com/caderek/gramma/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     mainProgram = "gramma";
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
