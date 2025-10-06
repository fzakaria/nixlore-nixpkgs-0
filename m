From: "Eval EXEC" <execvy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add libinput
Date: Mon, 06 Oct 2025 11:52:59 +0000
Message-ID: <449108.patch.8ce363cae610@nixpkgs.nixlore.dev>
In-Reply-To: <449108@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108/commits/8ce363cae6104cc6a57be3a803f4a3245e8ab3a6
X-GitHub-Login: eval-exec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpewebkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
index 0c860bec03bc..b6447aaf3f13 100644
--- a/pkgs/by-name/wp/wpewebkit/package.nix
+++ b/pkgs/by-name/wp/wpewebkit/package.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libjxl
     libpng
+    libinput
     libseccomp
     libsoup_3
     libtasn1
