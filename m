From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.clarabel: set __structuredAttrs
Date: Sun, 19 Jul 2026 01:21:59 +0000
Message-ID: <543381.patch.d40e5f39f6de@nixpkgs.nixlore.dev>
In-Reply-To: <543381@nixpkgs.nixlore.dev>
References: <543381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543381/commits/d40e5f39f6deafed624155ce1327c49a5fe0a0a6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clarabel/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/clarabel/default.nix b/pkgs/development/python-modules/clarabel/default.nix
index 6f9de3f4477b..0f650f7f928b 100644
--- a/pkgs/development/python-modules/clarabel/default.nix
+++ b/pkgs/development/python-modules/clarabel/default.nix
@@ -17,6 +17,9 @@ buildPythonPackage (finalAttrs: {
   version = "0.11.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
+  # upstream does not provide Cargo.lock outside of PyPI
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-58QcR/Dlmuq5mu//nlivSodT7lJpu+7L1VJvxvQblZg=";
