From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nasm: enable strictDeps
Date: Tue, 27 Oct 2026 11:55:50 +0000
Message-ID: <579632.patch.fa8a8a4cffa6@nixpkgs.nixlore.dev>
In-Reply-To: <579632@nixpkgs.nixlore.dev>
References: <579632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579632/commits/fa8a8a4cffa64df79bcecc6105ff3d6d790d5e33
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/na/nasm/package.nix b/pkgs/by-name/na/nasm/package.nix
index 9babb2241495..2dde8b2edcd9 100644
--- a/pkgs/by-name/na/nasm/package.nix
+++ b/pkgs/by-name/na/nasm/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ perl ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   doCheck = true;
