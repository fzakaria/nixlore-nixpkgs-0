From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/64] keyoxide-cli: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:26 +0000
Message-ID: <502781.patch.14f7e37933fc@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/14f7e37933fc13557bb8507c20759d4be3e674c6
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyoxide-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keyoxide-cli/package.nix b/pkgs/by-name/ke/keyoxide-cli/package.nix
index d7836b3ff99e..7e49eac175f6 100644
--- a/pkgs/by-name/ke/keyoxide-cli/package.nix
+++ b/pkgs/by-name/ke/keyoxide-cli/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command-line interface to locally verify decentralized identities";
     homepage = "https://codeberg.org/keyoxide/keyoxide-cli";
     license = lib.licenses.agpl3Plus;
-    maintainers = [ lib.maintainers.pyrox0 ];
+    maintainers = [ ];
     mainProgram = "keyoxide";
   };
 })
