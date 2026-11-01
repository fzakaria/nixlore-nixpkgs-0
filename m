From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fbc: enable strictDeps
Date: Sun, 01 Nov 2026 13:54:51 +0000
Message-ID: <581768.patch.0091e4537bec@nixpkgs.nixlore.dev>
In-Reply-To: <581768@nixpkgs.nixlore.dev>
References: <581768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581768/commits/0091e4537bec7b1474136796fda710e1b1f5e6ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fb/fbc/package.nix b/pkgs/by-name/fb/fbc/package.nix
index 0b99d8209d29..0993ba7bfef4 100644
--- a/pkgs/by-name/fb/fbc/package.nix
+++ b/pkgs/by-name/fb/fbc/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
     libxrandr
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   hardeningDisable = [
