From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lua.pkgs.libluv: reformat with "nixfmt -s"
Date: Fri, 24 Jul 2026 15:32:49 +0000
Message-ID: <545270.patch.4c82c0d5e05e@nixpkgs.nixlore.dev>
In-Reply-To: <545270@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270/commits/4c82c0d5e05ecf877deb5fb097ec6b4f3810731c
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/luv/lib.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/lua-modules/luv/lib.nix b/pkgs/development/lua-modules/luv/lib.nix
index 7ff3f705ec70..d6e6933d4817 100644
--- a/pkgs/development/lua-modules/luv/lib.nix
+++ b/pkgs/development/lua-modules/luv/lib.nix
@@ -31,10 +31,7 @@ stdenv.mkDerivation {
     lua
   ];
 
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+  nativeBuildInputs = [ cmake ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
 
   passthru.tests = {
     # Test luv too
