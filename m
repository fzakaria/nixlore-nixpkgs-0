From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] m1ddc: adopt
Date: Thu, 20 Nov 2025 15:10:39 +0000
Message-ID: <463506.patch.d050c4c3bf1a@nixpkgs.nixlore.dev>
In-Reply-To: <463506@nixpkgs.nixlore.dev>
References: <463506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463506/commits/d050c4c3bf1ab571e7ddbfcf64fbe5e2684ed344
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m1ddc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
index 540e712c8148..20ad022ecf8b 100644
--- a/pkgs/by-name/m1/m1ddc/package.nix
+++ b/pkgs/by-name/m1/m1ddc/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/waydabber/m1ddc";
     license = lib.licenses.mit;
     mainProgram = "m1ddc";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.amarshall ];
     platforms = [ "aarch64-darwin" ];
   };
 })
