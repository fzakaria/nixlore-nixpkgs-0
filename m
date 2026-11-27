From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clpeak: 3.0.4 -> 3.1.0
Date: Fri, 27 Nov 2026 08:39:06 +0000
Message-ID: <594019.patch.4b70097ef23c@nixpkgs.nixlore.dev>
In-Reply-To: <594019@nixpkgs.nixlore.dev>
References: <594019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594019/commits/4b70097ef23cb3a63c4e9493a1e302486482c341
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/krrishnarraj/clpeak/compare/3.0.4...3.1.0
---
 pkgs/by-name/cl/clpeak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clpeak/package.nix b/pkgs/by-name/cl/clpeak/package.nix
index 4dd02cbc35c0..fbd937a53319 100644
--- a/pkgs/by-name/cl/clpeak/package.nix
+++ b/pkgs/by-name/cl/clpeak/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clpeak";
-  version = "3.0.4";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "krrishnarraj";
     repo = "clpeak";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-gBGpf4MBhIPeDnVOAOgwQic9MYVQTN40Pdo4bdLbZQQ=";
+    hash = "sha256-+mv4a8sxtmn4j7tv62tYbIn9wwfKHcbLC/jOHgB3a0Q=";
   };
 
   nativeBuildInputs = [ cmake ];
