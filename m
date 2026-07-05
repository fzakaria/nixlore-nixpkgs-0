From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.livekit-protocol: 1.1.17 -> 2.0.1
Date: Sun, 05 Jul 2026 13:57:01 +0000
Message-ID: <538677.patch.fdbe7800a9cb@nixpkgs.nixlore.dev>
In-Reply-To: <538677@nixpkgs.nixlore.dev>
References: <538677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538677/commits/fdbe7800a9cbf59a5277e24dd3c8ef5b20c159c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
index a752f7eadb0e..bbf3cfde4de6 100644
--- a/pkgs/development/python-modules/livekit-protocol/default.nix
+++ b/pkgs/development/python-modules/livekit-protocol/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "livekit-protocol";
-  version = "1.1.17";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "python-sdks";
     tag = "protocol-v${version}";
-    hash = "sha256-XTBQi1ckwHw7bpd2jQWqwhDXO0iHQRirc2GjfDtYILA=";
+    hash = "sha256-09XmXOe4tUL0S8GXPJhkKXkjjlEzszucwrxY/izhU34=";
   };
 
   pypaBuildFlags = [ "livekit-protocol" ];
