From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] localtunnel: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:05 +0000
Message-ID: <502861.patch.8cb3c328f8ad@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/8cb3c328f8ad4c7fdb36693b55ad088bd289a864
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localtunnel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/localtunnel/package.nix b/pkgs/by-name/lo/localtunnel/package.nix
index 34781bea138e..6005a6ca1f5d 100644
--- a/pkgs/by-name/lo/localtunnel/package.nix
+++ b/pkgs/by-name/lo/localtunnel/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "CLI for localtunnel";
     homepage = "https://localtunnel.me";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "lt";
   };
 })
