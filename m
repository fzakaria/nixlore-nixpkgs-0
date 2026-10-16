From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxtst: enable structuredAttrs
Date: Fri, 16 Oct 2026 23:16:12 +0000
Message-ID: <575030.patch.63ab0d49815b@nixpkgs.nixlore.dev>
In-Reply-To: <575030@nixpkgs.nixlore.dev>
References: <575030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575030/commits/63ab0d49815bcb6a47333cc2c68e5bcf22a700e3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxtst/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxtst/package.nix b/pkgs/by-name/li/libxtst/package.nix
index 6cd9ababca26..0f612917a833 100644
--- a/pkgs/by-name/li/libxtst/package.nix
+++ b/pkgs/by-name/li/libxtst/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for the XTEST and RECORD X11 extensions";
     longDescription = ''
