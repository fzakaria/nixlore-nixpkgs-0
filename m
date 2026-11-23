From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] atasm: add strictDeps
Date: Mon, 23 Nov 2026 14:06:11 +0000
Message-ID: <592141.patch.f318658201f3@nixpkgs.nixlore.dev>
In-Reply-To: <592141@nixpkgs.nixlore.dev>
References: <592141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592141/commits/f318658201f35418ea536b4a0b3d063fd2d6fbd2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atasm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/at/atasm/package.nix b/pkgs/by-name/at/atasm/package.nix
index 23c4b09456b8..d8515325f7f4 100644
--- a/pkgs/by-name/at/atasm/package.nix
+++ b/pkgs/by-name/at/atasm/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  strictDeps = true;
+
   makeFlags = [
     "--directory=./src"
     "CC=cc"
