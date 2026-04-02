From: "S" <195176069+jqssun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] img4lib: fix lint
Date: Thu, 02 Apr 2026 10:24:44 +0000
Message-ID: <505976.patch.844f6a1001f5@nixpkgs.nixlore.dev>
In-Reply-To: <505976@nixpkgs.nixlore.dev>
References: <505976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505976/commits/844f6a1001f54b6cf45d613102458051c77b166a
X-GitHub-Login: jqssun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/img4lib/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/img4lib/package.nix b/pkgs/by-name/im/img4lib/package.nix
index df2511ab5066..617348434387 100644
--- a/pkgs/by-name/im/img4lib/package.nix
+++ b/pkgs/by-name/im/img4lib/package.nix
@@ -18,9 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xCWovBJ9cxT17u1uo+aUQnxDoYFQXYy9Qer0mD45aOU=";
   };
 
-  nativeBuildInputs =
-    [ pkg-config ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin gcc;
+  nativeBuildInputs = [ pkg-config ] ++ lib.optional stdenv.hostPlatform.isDarwin gcc;
 
   buildInputs = [
     lzfse
