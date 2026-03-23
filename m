From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/64] nrm: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:33 +0000
Message-ID: <502781.patch.d60946105fda@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/d60946105fda3554f33bed69fa4730f3807a8cc2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nr/nrm/package.nix b/pkgs/by-name/nr/nrm/package.nix
index dd379fe186e7..3c300672becc 100644
--- a/pkgs/by-name/nr/nrm/package.nix
+++ b/pkgs/by-name/nr/nrm/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Helps you switch between npm registries easily";
     homepage = "https://github.com/Pana/nrm";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "nrm";
   };
 })
