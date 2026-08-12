From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtasn1: enable structuredAttrs
Date: Wed, 12 Aug 2026 11:57:58 +0000
Message-ID: <551847.patch.64ebebdab1d4@nixpkgs.nixlore.dev>
In-Reply-To: <551847@nixpkgs.nixlore.dev>
References: <551847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551847/commits/64ebebdab1d4c7ff231777ea904211bd345d6294
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtasn1/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libtasn1/package.nix b/pkgs/by-name/li/libtasn1/package.nix
index 5516233d7ccc..3bd5a828f519 100644
--- a/pkgs/by-name/li/libtasn1/package.nix
+++ b/pkgs/by-name/li/libtasn1/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit gnutls samba qemu;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.gnu.org/software/libtasn1/";
     description = "ASN.1 library";
