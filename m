From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libssc: remove default fetchSubmodules
Date: Sun, 16 Nov 2025 13:24:50 +0000
Message-ID: <462230.patch.cda4f9a126c2@nixpkgs.nixlore.dev>
In-Reply-To: <462230@nixpkgs.nixlore.dev>
References: <462230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462230/commits/cda4f9a126c2216c34aaa8e44fbe57aa00e7ecbb
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libssc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libssc/package.nix b/pkgs/by-name/li/libssc/package.nix
index 728c0b8c2abc..dfe6705101ba 100644
--- a/pkgs/by-name/li/libssc/package.nix
+++ b/pkgs/by-name/li/libssc/package.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation rec {
     repo = "libssc";
     tag = "v${version}";
     hash = "sha256-vc3phLAURKXAVD/o4uiGkBtJ3wsbLEfkwygMltEhqug=";
-    fetchSubmodules = false;
   };
 
   buildInputs = [
