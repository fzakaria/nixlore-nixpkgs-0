From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ssort: add versionCheckHook
Date: Sun, 25 Oct 2026 09:15:31 +0000
Message-ID: <578702.patch.558132a14c53@nixpkgs.nixlore.dev>
In-Reply-To: <578702@nixpkgs.nixlore.dev>
References: <578702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578702/commits/558132a14c534cac8ff66af3d9bbbc4490347085
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/ssort/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
index 7258210ce97f..6e48b25120d4 100644
--- a/pkgs/development/python-modules/ssort/default.nix
+++ b/pkgs/development/python-modules/ssort/default.nix
@@ -6,6 +6,7 @@
   pathspec,
   pytestCheckHook,
   pyyaml,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -34,6 +35,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pyyaml
+    versionCheckHook
   ];
 
   preCheck = ''
