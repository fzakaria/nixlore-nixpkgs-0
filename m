From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kryoflux: set pname
Date: Sun, 01 Feb 2026 00:58:49 +0000
Message-ID: <485784.patch.23b530cc7b55@nixpkgs.nixlore.dev>
In-Reply-To: <485784@nixpkgs.nixlore.dev>
References: <485784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485784/commits/23b530cc7b556a4be348f835e783c0da735add4a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kryoflux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/kryoflux/package.nix b/pkgs/by-name/kr/kryoflux/package.nix
index 3a6e415feac8..95f5ec9d5049 100644
--- a/pkgs/by-name/kr/kryoflux/package.nix
+++ b/pkgs/by-name/kr/kryoflux/package.nix
@@ -9,7 +9,7 @@
   libusb1,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  name = "kryoflux";
+  pname = "kryoflux";
   version = "3.50";
   src = fetchurl {
     url = "https://www.kryoflux.com/download/kryoflux_${finalAttrs.version}_linux_r2.tar.gz";
