From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kati: 2026-02-12 -> 2026-09-18
Date: Thu, 08 Oct 2026 05:04:26 +0000
Message-ID: <571611.patch.7414261f9c85@nixpkgs.nixlore.dev>
In-Reply-To: <571611@nixpkgs.nixlore.dev>
References: <571611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571611/commits/7414261f9c85f4809505af58e27059d2108e7bea
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kati/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kati/package.nix b/pkgs/by-name/ka/kati/package.nix
index f3e1e621ff97..ba1335339596 100644
--- a/pkgs/by-name/ka/kati/package.nix
+++ b/pkgs/by-name/ka/kati/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kati-unstable";
-  version = "0-unstable-2026-02-12";
+  version = "0-unstable-2026-09-18";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "kati";
-    rev = "985493689b70e28970952bde44ac2a8433257b5e";
-    sha256 = "sha256-fn+eA/TBmiyQYeUQvviL/zc9qxUYfW1BaeqNCILsk+w=";
+    rev = "55ea1e26f4da6d52a4ddca8f36a130dc26120525";
+    sha256 = "sha256-VStvrYUQIBqv9TTbMOzCJYye8BrlIcRz1pmglVAabl4=";
   };
 
   patches = [
