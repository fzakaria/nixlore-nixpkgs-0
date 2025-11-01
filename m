From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmcert 2.2.0 is compatible with 9.0
Date: Sat, 01 Nov 2025 01:17:40 +0000
Message-ID: <457407.patch.a60985f50c50@nixpkgs.nixlore.dev>
In-Reply-To: <457407@nixpkgs.nixlore.dev>
References: <457407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457407/commits/a60985f50c50c4ab87a5233418ec04ebee026815
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/wasmcert/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/wasmcert/default.nix b/pkgs/development/coq-modules/wasmcert/default.nix
index 60cdc24283e8..124e78b285b8 100644
--- a/pkgs/development/coq-modules/wasmcert/default.nix
+++ b/pkgs/development/coq-modules/wasmcert/default.nix
@@ -32,7 +32,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (isEq "8.20") (isEq "2.4") "2.2.0")
+        (case (range "8.20" "9.0") (isEq "2.4") "2.2.0")
       ]
       null;
 
