From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stress-ng: 0.22.01 -> 0.22.02
Date: Tue, 03 Nov 2026 14:10:11 +0000
Message-ID: <582699.patch.30ff771b8f3d@nixpkgs.nixlore.dev>
In-Reply-To: <582699@nixpkgs.nixlore.dev>
References: <582699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582699/commits/30ff771b8f3da2838e6bc5d854828ccaaf52cbbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stress-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stress-ng/package.nix b/pkgs/by-name/st/stress-ng/package.nix
index aa2bd36d229b..09a4c776e8cf 100644
--- a/pkgs/by-name/st/stress-ng/package.nix
+++ b/pkgs/by-name/st/stress-ng/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stress-ng";
-  version = "0.22.01";
+  version = "0.22.02";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "stress-ng";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-PzHHc7ku4B1b+ksFj/A4nJwzf9LLcglFnXwUS3jOSi4=";
+    hash = "sha256-BnVnZuIU9JjcLnv6RBijhvGc7fMAD03fsZZKwORIgMA=";
   };
 
   postPatch = ''
