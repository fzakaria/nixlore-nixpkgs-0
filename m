From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pt2-clone: 1.93 -> 1.94
Date: Fri, 13 Nov 2026 22:29:43 +0000
Message-ID: <587869.patch.02b03f8dfda4@nixpkgs.nixlore.dev>
In-Reply-To: <587869@nixpkgs.nixlore.dev>
References: <587869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587869/commits/02b03f8dfda4eb3a5679a1f1cdfe4cddf8964a3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/pt2-clone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pt/pt2-clone/package.nix b/pkgs/by-name/pt/pt2-clone/package.nix
index 3790f61ca19f..88c65a1512f5 100644
--- a/pkgs/by-name/pt/pt2-clone/package.nix
+++ b/pkgs/by-name/pt/pt2-clone/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pt2-clone";
-  version = "1.93";
+  version = "1.94";
 
   src = fetchFromGitHub {
     owner = "8bitbubsy";
     repo = "pt2-clone";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-CT9rNGsxVxMEbmh4VhiP6rXmK75blpPqlSPjwjvpv6U=";
+    sha256 = "sha256-HwptXsA2vmZxmP7v7qblOl1JdZJZLWrHUF/S2jAgaH4=";
   };
 
   nativeBuildInputs = [ cmake ];
