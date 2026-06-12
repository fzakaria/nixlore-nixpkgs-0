From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hid-tools: 0.7 -> 0.12
Date: Fri, 12 Jun 2026 18:20:59 +0000
Message-ID: <531100.patch.d13601de13ec@nixpkgs.nixlore.dev>
In-Reply-To: <531100@nixpkgs.nixlore.dev>
References: <531100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531100/commits/d13601de13ec09dca6f3a474432f556e1443e5f4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://gitlab.freedesktop.org/libevdev/hid-tools/-/compare/0.7...0.12
---
 pkgs/by-name/hi/hid-tools/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hid-tools/package.nix b/pkgs/by-name/hi/hid-tools/package.nix
index 6266f2beb732..663dd228d381 100644
--- a/pkgs/by-name/hi/hid-tools/package.nix
+++ b/pkgs/by-name/hi/hid-tools/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "hid-tools";
-  version = "0.7";
+  version = "0.12";
 
   pyproject = true;
 
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonPackage rec {
     owner = "libevdev";
     repo = "hid-tools";
     rev = version;
-    hash = "sha256-h880jJcZDc9pIPf+nr30wu2i9y3saAKFZpooJ4MF67E=";
+    hash = "sha256-00Vsnjio8LEcuCfvNVEbFpJ2JabmMZqwXli1My5SVWs=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -28,6 +28,7 @@ python3.pkgs.buildPythonPackage rec {
     parse
     pyyaml
     click
+    pyroute2
     pyudev
     typing-extensions
   ];
