From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.5-unstable-2025-08-17 -> 11.5-unstable-2025-08-26
Date: Wed, 27 Aug 2025 05:39:42 +0000
Message-ID: <437403.patch.a1b387247a15@nixpkgs.nixlore.dev>
In-Reply-To: <437403@nixpkgs.nixlore.dev>
References: <437403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437403/commits/a1b387247a15ba26f9a3044785e45156b6a99b76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index c71b190539f2..046389e254ce 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.5-unstable-2025-08-17";
+  version = "11.5-unstable-2025-08-26";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "4f06eecf958c59561d624503af5b7524647d953f";
-    hash = "sha256-02N7wmPbukVFD4gssNu+WuLp0B7NmYXeMLQdWXeNivo=";
+    rev = "f2abd58b4311e3f873619a6da1e65c5ad3d81943";
+    hash = "sha256-4si8ObGNeM+grMR83pXppm50HZrw01tayQLePhwNRhk=";
   };
 
   buildInputs =
