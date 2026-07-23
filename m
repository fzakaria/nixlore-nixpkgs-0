From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-compute-runtime: 26.22.38646.4 -> 26.27.39122.11
Date: Thu, 23 Jul 2026 14:19:26 +0000
Message-ID: <544876.patch.514e596cd3fb@nixpkgs.nixlore.dev>
In-Reply-To: <544876@nixpkgs.nixlore.dev>
References: <544876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544876/commits/514e596cd3fb20e5ae67a8389c63f65f3b92d098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/intel/compute-runtime/compare/26.22.38646.4...26.27.39122.11

Changelog: https://github.com/intel/compute-runtime/releases/tag/26.27.39122.11
---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index 1e5ffa895573..3404a67d56dd 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-compute-runtime";
-  version = "26.22.38646.4";
+  version = "26.27.39122.11";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     tag = finalAttrs.version;
-    hash = "sha256-YjCRbYsq44U+pwdTnyA5lffJtSHVK2u3R2XRRNb6l9c=";
+    hash = "sha256-CbOtBgYlvn5r15gB7skmmZ+ZvRwq7FFtouICakku0ls=";
   };
 
   nativeBuildInputs = [
