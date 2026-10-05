From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ledger-bitcoin: 0.4.1 -> 0.4.3
Date: Mon, 05 Oct 2026 10:51:39 +0000
Message-ID: <570460.patch.ca9b50afaf29@nixpkgs.nixlore.dev>
In-Reply-To: <570460@nixpkgs.nixlore.dev>
References: <570460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570460/commits/ca9b50afaf298b5a38bdfa23485c8816688fdc8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ledger-bitcoin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ledger-bitcoin/default.nix b/pkgs/development/python-modules/ledger-bitcoin/default.nix
index 3497de74fb94..a9444657cc75 100644
--- a/pkgs/development/python-modules/ledger-bitcoin/default.nix
+++ b/pkgs/development/python-modules/ledger-bitcoin/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ledger-bitcoin";
-  version = "0.4.1";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "ledger_bitcoin";
-    hash = "sha256-PLQpftflV++YNJzcvWZ+9zaMBH1oGMfNy8p6+YuABrY=";
+    hash = "sha256-Z/jMws4AeDFl23la8Fd4bbXb037Vl440FcFHRt/KcnA=";
   };
 
   nativeBuildInputs = [ setuptools ];
