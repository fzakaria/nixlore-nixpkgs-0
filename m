From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmad: enable strictDeps
Date: Mon, 07 Sep 2026 22:50:12 +0000
Message-ID: <561069.patch.a086377e5825@nixpkgs.nixlore.dev>
In-Reply-To: <561069@nixpkgs.nixlore.dev>
References: <561069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561069/commits/a086377e58251f336df3473d7456960e99f12652
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libmad/package.nix b/pkgs/by-name/li/libmad/package.nix
index e2f1cf59cc2e..5daac1a367f8 100644
--- a/pkgs/by-name/li/libmad/package.nix
+++ b/pkgs/by-name/li/libmad/package.nix
@@ -70,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoconf ];
 
+  strictDeps = true;
+
   preConfigure = "autoconf";
 
   passthru.tests = {
