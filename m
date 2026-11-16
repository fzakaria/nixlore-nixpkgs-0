From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sassc: enable strictDeps
Date: Mon, 16 Nov 2026 13:33:29 +0000
Message-ID: <589017.patch.32e610939fd1@nixpkgs.nixlore.dev>
In-Reply-To: <589017@nixpkgs.nixlore.dev>
References: <589017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589017/commits/32e610939fd1b486c331f944f9062450eac1522d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sassc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/sassc/package.nix b/pkgs/by-name/sa/sassc/package.nix
index ee72d5670534..90a6d97df6da 100644
--- a/pkgs/by-name/sa/sassc/package.nix
+++ b/pkgs/by-name/sa/sassc/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libsass ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   meta = {
