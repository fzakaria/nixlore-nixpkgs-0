From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.txzmq: set structuredAttrs, strictDeps
Date: Thu, 06 Aug 2026 15:40:07 +0000
Message-ID: <549915.patch.71e328413fa3@nixpkgs.nixlore.dev>
In-Reply-To: <549915@nixpkgs.nixlore.dev>
References: <549915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549915/commits/71e328413fa3a27ddcc0cc4664fcbad88ab8560d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txzmq/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/txzmq/default.nix b/pkgs/development/python-modules/txzmq/default.nix
index ec02ee7e0892..87051dd144df 100644
--- a/pkgs/development/python-modules/txzmq/default.nix
+++ b/pkgs/development/python-modules/txzmq/default.nix
@@ -13,6 +13,9 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchPypi {
     inherit version;
     pname = "txZMQ";
