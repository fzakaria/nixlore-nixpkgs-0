From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libice: enable structuredAttrs
Date: Sun, 18 Oct 2026 16:58:56 +0000
Message-ID: <575664.patch.11353dbc7c1d@nixpkgs.nixlore.dev>
In-Reply-To: <575664@nixpkgs.nixlore.dev>
References: <575664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575664/commits/11353dbc7c1dd763214f763807a8be0ea8f0ab06
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libice/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libice/package.nix b/pkgs/by-name/li/libice/package.nix
index c28044fa877e..d8f7df1ac902 100644
--- a/pkgs/by-name/li/libice/package.nix
+++ b/pkgs/by-name/li/libice/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Inter-Client Exchange Library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libice";
