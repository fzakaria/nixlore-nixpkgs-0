From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxau: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:10:24 +0000
Message-ID: <576343.patch.1b7218ce1c03@nixpkgs.nixlore.dev>
In-Reply-To: <576343@nixpkgs.nixlore.dev>
References: <576343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576343/commits/1b7218ce1c03e23e7018699fe08b75b0ab3ac92f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxau/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxau/package.nix b/pkgs/by-name/li/libxau/package.nix
index e9c67d2beb87..5e724f01b45a 100644
--- a/pkgs/by-name/li/libxau/package.nix
+++ b/pkgs/by-name/li/libxau/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Functions for handling Xauthority files and entries.";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxau";
