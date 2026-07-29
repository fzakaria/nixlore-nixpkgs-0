From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixos-vars: enable __structuredAttrs in order to make nixpkgs-vet happy
Date: Wed, 29 Jul 2026 18:52:40 +0000
Message-ID: <547171.patch.29f345615580@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/29f345615580020c1534bb1ed6be9e4dcc40b7b2
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
index 54eecc33d491..c7f13b04b9f4 100644
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -10,6 +10,8 @@
 }:
 
 python3Packages.buildPythonApplication {
+  __structuredAttrs = true;
+
   name = "nixos-vars";
   format = "pyproject";
   nativeBuildInputs = [
