From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-cmt-cat: 26.06 -> 26.11
Date: Fri, 27 Nov 2026 18:23:06 +0000
Message-ID: <594292.patch.ee7aa2f8a638@nixpkgs.nixlore.dev>
In-Reply-To: <594292@nixpkgs.nixlore.dev>
References: <594292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594292/commits/ee7aa2f8a638a162cfc2b82e73b1b20b8b5ccc2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-cmt-cat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-cmt-cat/package.nix b/pkgs/by-name/in/intel-cmt-cat/package.nix
index 42bfe92cf37c..5272e5efbfaf 100644
--- a/pkgs/by-name/in/intel-cmt-cat/package.nix
+++ b/pkgs/by-name/in/intel-cmt-cat/package.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "26.06";
+  version = "26.11";
   pname = "intel-cmt-cat";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-cmt-cat";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-4rpmbQzxLD7FrtIzE+iE4G0sU7Dvz4rWs4MSlJqZcok=";
+    sha256 = "sha256-Dob5mngETWKPqTSw/LRrpV9/f7nEF6FBdCpjMvK5n+w=";
   };
 
   enableParallelBuilding = true;
