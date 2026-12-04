From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.31 -> 2.5.36
Date: Fri, 04 Dec 2026 07:38:01 +0000
Message-ID: <597384.patch.8f0b3e579dd5@nixpkgs.nixlore.dev>
In-Reply-To: <597384@nixpkgs.nixlore.dev>
References: <597384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597384/commits/8f0b3e579dd5fb741b5989304b2b6980f0e690d8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.31...2.5.36

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.36

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 71ea370cdba4..9327051acd27 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.31";
+  version = "2.5.36";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-dkaK2dooyslP9n3Yyz9/Yt6MvoDqtfC6TM4rXwY9cJA=";
+    hash = "sha256-vxLy9UG2VZNGPVRju4A2q3J41XuhzyZ1RHimrpDClDs=";
   };
 
   build-system = [
