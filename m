From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libxft: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:06:10 +0000
Message-ID: <590940.patch.fe6e735a5a16@nixpkgs.nixlore.dev>
In-Reply-To: <590940@nixpkgs.nixlore.dev>
References: <590940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590940/commits/fe6e735a5a1609a1ec72302619361452b34a84f3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxft/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxft/package.nix b/pkgs/by-name/li/libxft/package.nix
index f26a9585c48f..7ec16112ff42 100644
--- a/pkgs/by-name/li/libxft/package.nix
+++ b/pkgs/by-name/li/libxft/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X FreeType library";
     longDescription = ''
