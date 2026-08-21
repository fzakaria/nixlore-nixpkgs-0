From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.jsonlines: set structuredAttrs
Date: Fri, 21 Aug 2026 21:59:40 +0000
Message-ID: <555214.patch.7b390b8694ca@nixpkgs.nixlore.dev>
In-Reply-To: <555214@nixpkgs.nixlore.dev>
References: <555214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555214/commits/7b390b8694cab1a8b916f0c21012fd91de01d2b0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonlines/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jsonlines/default.nix b/pkgs/development/python-modules/jsonlines/default.nix
index d5178c9294ea..7dde945c5028 100644
--- a/pkgs/development/python-modules/jsonlines/default.nix
+++ b/pkgs/development/python-modules/jsonlines/default.nix
@@ -10,6 +10,8 @@
 buildPythonPackage (finalAttrs: {
   pname = "jsonlines";
   version = "4.0.0";
+
+  __structuredAttrs = true;
   pyproject = true;
 
   src = fetchFromGitHub {
