From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-anywhere: 1.13.0 -> 1.14.0
Date: Sat, 05 Dec 2026 11:53:03 +0000
Message-ID: <597904.patch.b35841ffb6ee@nixpkgs.nixlore.dev>
In-Reply-To: <597904@nixpkgs.nixlore.dev>
References: <597904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597904/commits/b35841ffb6ee87b31b30c1268ff69a56fdc28f1a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77787b21df320dcc2726375b2ea67534fa9a36ef)
---
 pkgs/by-name/ni/nixos-anywhere/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-anywhere/package.nix b/pkgs/by-name/ni/nixos-anywhere/package.nix
index 496b2272c80e..c00f2304ea8e 100644
--- a/pkgs/by-name/ni/nixos-anywhere/package.nix
+++ b/pkgs/by-name/ni/nixos-anywhere/package.nix
@@ -31,12 +31,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nixos-anywhere";
-  version = "1.13.0";
+  version = "1.14.0";
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nixos-anywhere";
     rev = finalAttrs.version;
-    hash = "sha256-61zO8zsFE8C104hCTv04z6a4H8U03OEMrRAXtGsszkE=";
+    hash = "sha256-OFtS8OfR9dIQGsXi9+aIKz7QOECQYTSKyGxFBQUuw20=";
   };
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
