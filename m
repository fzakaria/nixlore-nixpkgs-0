From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgpdump: 0.37 -> 0.38
Date: Fri, 25 Sep 2026 13:45:41 +0000
Message-ID: <566853.patch.444508359fb8@nixpkgs.nixlore.dev>
In-Reply-To: <566853@nixpkgs.nixlore.dev>
References: <566853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566853/commits/444508359fb83f0fdbb36499fe050433a2512a5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgpdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgpdump/package.nix b/pkgs/by-name/pg/pgpdump/package.nix
index d1f7391b0fc8..86effbb3c9fd 100644
--- a/pkgs/by-name/pg/pgpdump/package.nix
+++ b/pkgs/by-name/pg/pgpdump/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgpdump";
-  version = "0.37";
+  version = "0.38";
 
   src = fetchFromGitHub {
     owner = "kazu-yamamoto";
     repo = "pgpdump";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-nB7f6VTxRidymi9RV7W1x9JbWi9Eoa/CYzYmekYDVOo=";
+    sha256 = "sha256-cZsPactb1Cm8g94LUlvLWednPIX9+osj0xCgkcC85sE=";
   };
 
   nativeBuildInputs = [
