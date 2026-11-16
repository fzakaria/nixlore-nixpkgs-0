From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nfcpy: enable darwin support
Date: Mon, 16 Nov 2026 23:09:23 +0000
Message-ID: <589226.patch.0457b9467cb7@nixpkgs.nixlore.dev>
In-Reply-To: <589226@nixpkgs.nixlore.dev>
References: <589226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589226/commits/0457b9467cb7c2ab732e8e03134a2c6c1a72a880
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nfcpy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nfcpy/default.nix b/pkgs/development/python-modules/nfcpy/default.nix
index 95b70f097ece..0be88919429a 100644
--- a/pkgs/development/python-modules/nfcpy/default.nix
+++ b/pkgs/development/python-modules/nfcpy/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage (finalAttrs: {
   version = "1.0.4";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "nfcpy";
     repo = "nfcpy";
