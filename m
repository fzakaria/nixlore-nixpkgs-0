From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.usearch: enable __structuredAttrs
Date: Mon, 29 Jun 2026 15:28:20 +0000
Message-ID: <536703.patch.82b984dc43f1@nixpkgs.nixlore.dev>
In-Reply-To: <536703@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703/commits/82b984dc43f13a79fbc7f9dcb6a4ddc163e15ff5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/usearch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/usearch/default.nix b/pkgs/development/python-modules/usearch/default.nix
index 46691817f450..a96ab35aa19a 100644
--- a/pkgs/development/python-modules/usearch/default.nix
+++ b/pkgs/development/python-modules/usearch/default.nix
@@ -19,6 +19,7 @@
 buildPythonPackage {
   inherit (pkgs.usearch) pname version src;
   pyproject = true;
+  __structuredAttrs = true;
 
   postPatch = ''
     substituteInPlace python/usearch/__init__.py \
