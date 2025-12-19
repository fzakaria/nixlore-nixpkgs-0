From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openseachest: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 16:11:03 +0000
Message-ID: <472437.patch.b7bb7f6e22a6@nixpkgs.nixlore.dev>
In-Reply-To: <472437@nixpkgs.nixlore.dev>
References: <472437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472437/commits/b7bb7f6e22a61c835c991a680f497e29a97af0e6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openseachest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openseachest/package.nix b/pkgs/by-name/op/openseachest/package.nix
index 76ca18f42197..3b581cad423d 100644
--- a/pkgs/by-name/op/openseachest/package.nix
+++ b/pkgs/by-name/op/openseachest/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  makeFlags = [ "-C Make/gcc" ];
+  makeFlags = [ "--directory=Make/gcc" ];
   buildFlags = [ "release" ];
 
   installPhase = ''
