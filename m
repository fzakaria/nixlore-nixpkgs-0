From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snabb: 2024.08 -> 2026.11
Date: Tue, 17 Nov 2026 13:27:00 +0000
Message-ID: <589512.patch.62478cdc5125@nixpkgs.nixlore.dev>
In-Reply-To: <589512@nixpkgs.nixlore.dev>
References: <589512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589512/commits/62478cdc51256adf29b49caa54e0c9f9273140c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snabb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snabb/package.nix b/pkgs/by-name/sn/snabb/package.nix
index d42b8e1419e3..4b523cac2f5c 100644
--- a/pkgs/by-name/sn/snabb/package.nix
+++ b/pkgs/by-name/sn/snabb/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snabb";
-  version = "2024.08";
+  version = "2026.11";
 
   src = fetchFromGitHub {
     owner = "snabbco";
     repo = "snabb";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-2ULkzNeyEkXFdd8BUEcY5wZswh8Z4s4ONqSQbeWK2Qs=";
+    sha256 = "sha256-CIPEl/b8tLW82Yd6KHBTVZYnjUsdy9lugwYOfqqhzE4=";
   };
 
   installPhase = ''
