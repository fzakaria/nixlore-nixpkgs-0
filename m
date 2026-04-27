From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.paypal-checkout-serversdk: drop changelog url
Date: Mon, 27 Apr 2026 19:54:10 +0000
Message-ID: <514166.patch.93c42fbbbc90@nixpkgs.nixlore.dev>
In-Reply-To: <514166@nixpkgs.nixlore.dev>
References: <514166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514166/commits/93c42fbbbc90db7714880f44fe8ef4821e327cb0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repo was removed, but the package is still used in Pretix for the
time being.
---
 .../python-modules/paypal-checkout-serversdk/default.nix         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix b/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
index 7db5b1a863ad..d8709d0478a7 100644
--- a/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
+++ b/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
@@ -43,7 +43,6 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/paypal/Checkout-Python-SDK/releases/tag/${version}";
     description = "Python SDK for Checkout RESTful APIs";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
