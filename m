From: "aware70" <7832566+aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xine-lib: 1.2.13-unstable-2024-06-29 -> 1.2.13-unstable-2025-11-03
Date: Fri, 21 Nov 2025 20:29:58 +0000
Message-ID: <463851.patch.37179bcb3366@nixpkgs.nixlore.dev>
In-Reply-To: <463851@nixpkgs.nixlore.dev>
References: <463851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463851/commits/37179bcb33660f29100810edc59ddc57b9b6811c
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xine-lib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xi/xine-lib/package.nix b/pkgs/by-name/xi/xine-lib/package.nix
index df0c842a65c8..db5043e00776 100644
--- a/pkgs/by-name/xi/xine-lib/package.nix
+++ b/pkgs/by-name/xi/xine-lib/package.nix
@@ -32,12 +32,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xine-lib";
-  version = "1.2.13-unstable-2024-06-29";
+  version = "1.2.13-unstable-2025-11-03";
 
   src = fetchhg {
     url = "http://hg.code.sf.net/p/xine/xine-lib-1.2";
-    rev = "53845e2f6b1f3b69328de5c030c0ab27eb8f043d";
-    hash = "sha256-O5lIYmNC2TpoY4QbPMsDWxNOoxdw61967Q4QG9d/+Bg=";
+    rev = "405a16a848927ed9861d6ac177c7e9624ecf58d1";
+    hash = "sha256-Q+PcpVMgV2b+htEhTlUK63ZpuJ9Vz+dlmBhNiO8PC2A=";
   };
 
   outputs = [
