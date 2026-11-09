From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.outlines-core: fix build with system oniguruma
Date: Mon, 09 Nov 2026 12:46:35 +0000
Message-ID: <585433.patch.965aa335078f@nixpkgs.nixlore.dev>
In-Reply-To: <585433@nixpkgs.nixlore.dev>
References: <585433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585433/commits/965aa335078ffec5f0eb77a7d2d3eb4b96ba8c45
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/outlines-core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
index 79f1c7c127da..08817cbff17e 100644
--- a/pkgs/development/python-modules/outlines-core/default.nix
+++ b/pkgs/development/python-modules/outlines-core/default.nix
@@ -10,6 +10,7 @@
   rustc,
 
   # buildInputs
+  oniguruma,
   openssl,
 
   # build-system
@@ -66,6 +67,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    oniguruma
     openssl
   ];
 
