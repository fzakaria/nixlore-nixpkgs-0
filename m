From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] webassemblyjs-cli: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:27 +0000
Message-ID: <502861.patch.44cf0e029026@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/44cf0e0290268df4250cf5ce0b34ae59c6949b97
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webassemblyjs-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webassemblyjs-cli/package.nix b/pkgs/by-name/we/webassemblyjs-cli/package.nix
index 36ff6d4864d2..a9d396c7ae59 100644
--- a/pkgs/by-name/we/webassemblyjs-cli/package.nix
+++ b/pkgs/by-name/we/webassemblyjs-cli/package.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Toolbox for WebAssembly";
     homepage = "https://webassembly.js.org";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
