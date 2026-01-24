From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] exactaudiocopy: set pname and version instead of name
Date: Sat, 24 Jan 2026 03:50:24 +0000
Message-ID: <483261.patch.a5fc1f6cfa5b@nixpkgs.nixlore.dev>
In-Reply-To: <483261@nixpkgs.nixlore.dev>
References: <483261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483261/commits/a5fc1f6cfa5b25fafd4b0a0f029dc90e1cd994b4
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exactaudiocopy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exactaudiocopy/package.nix b/pkgs/by-name/ex/exactaudiocopy/package.nix
index 52dcb505b482..d341a353994f 100644
--- a/pkgs/by-name/ex/exactaudiocopy/package.nix
+++ b/pkgs/by-name/ex/exactaudiocopy/package.nix
@@ -77,7 +77,7 @@ let
   };
 in
 symlinkJoin {
-  name = "${pname}-${version}";
+  inherit pname version;
 
   paths = [
     wrapper
