From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.androidtvremote2: 0.3.2 -> 0.3.3
Date: Mon, 09 Nov 2026 10:56:37 +0000
Message-ID: <585385.patch.916aad60abd0@nixpkgs.nixlore.dev>
In-Reply-To: <585385@nixpkgs.nixlore.dev>
References: <585385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585385/commits/916aad60abd0c4461d1e2f0d22dd95ec898e3da8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/androidtvremote2/compare/v0.3.2...v0.3.3

Changelog: https://github.com/tronikos/androidtvremote2/releases/tag/v0.3.3
---
 pkgs/development/python-modules/androidtvremote2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/androidtvremote2/default.nix b/pkgs/development/python-modules/androidtvremote2/default.nix
index fdccc81750b5..fd9a537ea255 100644
--- a/pkgs/development/python-modules/androidtvremote2/default.nix
+++ b/pkgs/development/python-modules/androidtvremote2/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "androidtvremote2";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "androidtvremote2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zyM9s8gtL0lBGd2hkANZRNsG7BEZv+c7Agexpk80OT0=";
+    hash = "sha256-h6ChwRkR+aZRh/Qp7jlkxc7dPRtUrdDK9p59qCaM7n8=";
   };
 
   build-system = [ setuptools ];
