From: "Patrick Jeremic" <pjeremic@chorus.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ledger-bitcoin: add missing hidapi dependency
Date: Wed, 11 Feb 2026 17:00:53 +0000
Message-ID: <489472.patch.4f2971fd5a0e@nixpkgs.nixlore.dev>
In-Reply-To: <489472@nixpkgs.nixlore.dev>
References: <489472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489472/commits/4f2971fd5a0e185757ac907dd7e773aec65b6a36
X-GitHub-Login: patrickjeremic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ledger-bitcoin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ledger-bitcoin/default.nix b/pkgs/development/python-modules/ledger-bitcoin/default.nix
index 5c0d96015904..c847dd1dd9dc 100644
--- a/pkgs/development/python-modules/ledger-bitcoin/default.nix
+++ b/pkgs/development/python-modules/ledger-bitcoin/default.nix
@@ -8,6 +8,7 @@
   bip32,
   coincurve,
   typing-extensions,
+  hidapi,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,7 @@ buildPythonPackage rec {
     bip32
     coincurve
     typing-extensions
+    hidapi
   ];
 
   pythonImportsCheck = [ "ledger_bitcoin" ];
