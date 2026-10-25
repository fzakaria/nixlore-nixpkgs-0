From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.connect-box3: 0.2.1 -> 0.2.2
Date: Sun, 25 Oct 2026 22:26:43 +0000
Message-ID: <579002.patch.13c6808325d6@nixpkgs.nixlore.dev>
In-Reply-To: <579002@nixpkgs.nixlore.dev>
References: <579002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579002/commits/13c6808325d62f6eb013fd91c846f3ecae0d8432
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-connect-box3/compare/0.2.1...0.2.2

Changelog: https://github.com/home-assistant-ecosystem/python-connect-box3/releases/tag/0.2.2
---
 pkgs/development/python-modules/connect-box3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/connect-box3/default.nix b/pkgs/development/python-modules/connect-box3/default.nix
index e9fd4a33a4d5..7cfe0bc36f65 100644
--- a/pkgs/development/python-modules/connect-box3/default.nix
+++ b/pkgs/development/python-modules/connect-box3/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "connect-box3";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-connect-box3";
     tag = finalAttrs.version;
-    hash = "sha256-eLrCMziV/+maLIded1n0248Xb14uVBps/gzTUz8NMMc=";
+    hash = "sha256-DwR/B0qB8XS3o/MAjC7Cvh83nBm95gkTbxW8gF3ws0g=";
   };
 
   build-system = [ hatchling ];
