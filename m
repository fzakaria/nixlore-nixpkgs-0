From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openvino: 2026.4.0 -> 2026.4.1
Date: Tue, 17 Nov 2026 05:02:32 +0000
Message-ID: <589326.patch.fcc17ec0aaba@nixpkgs.nixlore.dev>
In-Reply-To: <589326@nixpkgs.nixlore.dev>
References: <589326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589326/commits/fcc17ec0aabad349ae69de1ee414318337d68609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvinotoolkit/openvino/compare/2026.4.0...2026.4.1

Changelog: https://github.com/openvinotoolkit/openvino/releases/tag/2026.4.1
---
 pkgs/by-name/op/openvino/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index ac8ec9a4b6c5..e1cdf9aa35a3 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -55,14 +55,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino";
-  version = "2026.4.0";
+  version = "2026.4.1";
 
   src = fetchFromGitHub {
     owner = "openvinotoolkit";
     repo = "openvino";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-WIFbm2/lptoJGBVqpYM/qD9MHOTpayMT95fXOLmlfP4=";
+    hash = "sha256-C1qRg0GX+K5tUui66lvK9RzdInIJzXAKyvjkMyB5ce0=";
   };
 
   outputs = [
