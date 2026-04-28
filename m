From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openturns: 1.26 -> 1.28
Date: Tue, 28 Apr 2026 15:42:47 +0000
Message-ID: <514448.patch.a0f07ffe371e@nixpkgs.nixlore.dev>
In-Reply-To: <514448@nixpkgs.nixlore.dev>
References: <514448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514448/commits/a0f07ffe371ec5640b5c4751b6101e47af365fa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openturns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openturns/package.nix b/pkgs/by-name/op/openturns/package.nix
index 25d97942744b..42ec40d76fec 100644
--- a/pkgs/by-name/op/openturns/package.nix
+++ b/pkgs/by-name/op/openturns/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openturns";
-  version = "1.26";
+  version = "1.28";
 
   src = fetchFromGitHub {
     owner = "openturns";
     repo = "openturns";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2z4tTTvDpc+AsPbiL528Y5zNf62v1u4nVaUpk22d+wo=";
+    hash = "sha256-aePaNPZXH9mFf4bfP1U3xIGoL6wptnR7N5IyzN/CBLU=";
   };
 
   nativeBuildInputs = [
