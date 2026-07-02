From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] hyprlang: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 20:24:51 +0000
Message-ID: <537928.patch.3bef06d39855@nixpkgs.nixlore.dev>
In-Reply-To: <537928@nixpkgs.nixlore.dev>
References: <537928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537928/commits/3bef06d39855b756e24d15846f723b8c788b7de8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 335e15a79cad4617e78047d37116348c23518e71)
---
 pkgs/by-name/hy/hyprlang/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hy/hyprlang/package.nix b/pkgs/by-name/hy/hyprlang/package.nix
index 54ba47a80171..86aaf9d5cc68 100644
--- a/pkgs/by-name/hy/hyprlang/package.nix
+++ b/pkgs/by-name/hy/hyprlang/package.nix
@@ -34,6 +34,9 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
+
   meta = {
     homepage = "https://github.com/hyprwm/hyprlang";
     description = "Official implementation library for the hypr config language";
