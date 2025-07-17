From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libcmis: explicitly specify boost location
Date: Thu, 17 Jul 2025 09:31:27 +0000
Message-ID: <426045.patch.173ad91bc76d@nixpkgs.nixlore.dev>
In-Reply-To: <426045@nixpkgs.nixlore.dev>
References: <426045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426045/commits/173ad91bc76d8e357fa63e48d30fa336a59326ad
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcmis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libcmis/package.nix b/pkgs/by-name/li/libcmis/package.nix
index cabd55bd5f78..f0b39eeff446 100644
--- a/pkgs/by-name/li/libcmis/package.nix
+++ b/pkgs/by-name/li/libcmis/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--disable-werror"
     "DOCBOOK2MAN=${docbook2x}/bin/docbook2man"
+    "--with-boost=${boost.dev}"
   ];
 
   doCheck = true;
