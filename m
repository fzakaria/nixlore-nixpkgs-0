From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvz-portable-unwrapped: 0.3.0 -> 0.3.1
Date: Wed, 09 Dec 2026 16:53:14 +0000
Message-ID: <599923.patch.470f3f2d33b3@nixpkgs.nixlore.dev>
In-Reply-To: <599923@nixpkgs.nixlore.dev>
References: <599923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599923/commits/470f3f2d33b3388373785b8e56377840ea4c2070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvz-portable-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
index 738630cd92ab..9dd42a209933 100644
--- a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
+++ b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pvz-portable-unwrapped";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "wszqkzqk";
     repo = "PvZ-Portable";
     tag = finalAttrs.version;
-    hash = "sha256-wW627PWA8Xekb85f7yZPAg1qP48KsK2K1MBoGmBfedU=";
+    hash = "sha256-6JIE6hFnC/tg3vD3phm/fp8FGHZnmYUU39ibVv5ZtBI=";
   };
 
   nativeBuildInputs = [
