From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.diffimg: set __structuredAttrs
Date: Sun, 09 Aug 2026 03:11:04 +0000
Message-ID: <550680.patch.4c7b7dd16f69@nixpkgs.nixlore.dev>
In-Reply-To: <550680@nixpkgs.nixlore.dev>
References: <550680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550680/commits/4c7b7dd16f69d676b16a6eb5b0f0916fd4e4003a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffimg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/diffimg/default.nix b/pkgs/development/python-modules/diffimg/default.nix
index d1f5cd738682..1a9e84040cc8 100644
--- a/pkgs/development/python-modules/diffimg/default.nix
+++ b/pkgs/development/python-modules/diffimg/default.nix
@@ -11,6 +11,8 @@
 buildPythonPackage {
   pname = "diffimg";
   version = "0.3.0"; # github recognized 0.1.3, there's a v0.1.5 tag and setup.py says 0.3.0
+
+  __structureAttrs = true;
   pyproject = true;
 
   src = fetchFromGitHub {
