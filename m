From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tonewinner-rs232: 1.2.2 -> 1.3.0
Date: Sun, 18 Oct 2026 09:56:17 +0000
Message-ID: <575551.patch.cc0c909189f8@nixpkgs.nixlore.dev>
In-Reply-To: <575551@nixpkgs.nixlore.dev>
References: <575551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575551/commits/cc0c909189f80816d80cc8e16b6cf448e8b948ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tonewinner-rs232/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tonewinner-rs232/default.nix b/pkgs/development/python-modules/tonewinner-rs232/default.nix
index 1d8b06611e7a..46b0373e245e 100644
--- a/pkgs/development/python-modules/tonewinner-rs232/default.nix
+++ b/pkgs/development/python-modules/tonewinner-rs232/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tonewinner-rs232";
-  version = "1.2.2";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emma-sg";
     repo = "tonewinner-rs232";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zi7yjEv1GXBfETiHLs7RbQNk1z5jK35wHEs49/z/mjw=";
+    hash = "sha256-j5xDN5HG9tSN5WNoSXJoNAgcxF+gmxynwHVGCRgOiWw=";
   };
 
   build-system = [ uv-build ];
