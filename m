From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnetfilter_acct: add dev output
Date: Wed, 21 Jan 2026 12:04:53 +0000
Message-ID: <482264.patch.e150fa27bf78@nixpkgs.nixlore.dev>
In-Reply-To: <482264@nixpkgs.nixlore.dev>
References: <482264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482264/commits/e150fa27bf781e2b200626523ac605bcb6a8ac6a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnetfilter_acct/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libnetfilter_acct/package.nix b/pkgs/by-name/li/libnetfilter_acct/package.nix
index c39c5cc26de2..42122399f960 100644
--- a/pkgs/by-name/li/libnetfilter_acct/package.nix
+++ b/pkgs/by-name/li/libnetfilter_acct/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libmnl ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = {
     homepage = "https://www.netfilter.org/projects/libnetfilter_acct/";
     description = "Userspace library providing interface to extended accounting infrastructure";
