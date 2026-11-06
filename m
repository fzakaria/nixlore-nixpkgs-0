From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libb2: enable structuredAttrs
Date: Fri, 06 Nov 2026 16:28:00 +0000
Message-ID: <584082.patch.d09430babe67@nixpkgs.nixlore.dev>
In-Reply-To: <584082@nixpkgs.nixlore.dev>
References: <584082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584082/commits/d09430babe67328b4af05e4ac0fbc88ec378476d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libb2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libb2/package.nix b/pkgs/by-name/li/libb2/package.nix
index 5f3b666afbd3..cc41056fe1d0 100644
--- a/pkgs/by-name/li/libb2/package.nix
+++ b/pkgs/by-name/li/libb2/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "BLAKE2 family of cryptographic hash functions";
     homepage = "https://blake2.net/";
