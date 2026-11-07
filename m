From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.humanize: use pytest-benchmark-stub
Date: Sat, 07 Nov 2026 03:07:23 +0000
Message-ID: <584255.patch.ffaeb2c794c6@nixpkgs.nixlore.dev>
In-Reply-To: <584255@nixpkgs.nixlore.dev>
References: <584255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584255/commits/ffaeb2c794c6148c372040368a1b861f10d62165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
index a2e96f3f01c4..a7341c68707d 100644
--- a/pkgs/development/python-modules/humanize/default.nix
+++ b/pkgs/development/python-modules/humanize/default.nix
@@ -6,7 +6,7 @@
   gettext,
   hatch-vcs,
   hatchling,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytestCheckHook,
   python,
 }:
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     freezegun
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
