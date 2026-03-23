From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.aws-request-signer: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:34 +0000
Message-ID: <502861.patch.ee3432dcfe2c@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/ee3432dcfe2c22001203ef1bc5595a28b6f2133e
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aws-request-signer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aws-request-signer/default.nix b/pkgs/development/python-modules/aws-request-signer/default.nix
index f2958b42a71c..249d719c7822 100644
--- a/pkgs/development/python-modules/aws-request-signer/default.nix
+++ b/pkgs/development/python-modules/aws-request-signer/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     description = "Python library to sign AWS requests using AWS Signature V4";
     homepage = "https://github.com/iksteen/aws-request-signer";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
