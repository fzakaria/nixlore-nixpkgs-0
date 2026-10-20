From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbfile: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:18:51 +0000
Message-ID: <576353.patch.35e1bf4625c2@nixpkgs.nixlore.dev>
In-Reply-To: <576353@nixpkgs.nixlore.dev>
References: <576353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576353/commits/35e1bf4625c2a6bdcf583ef9ae199fe195586976
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxkbfile/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxkbfile/package.nix b/pkgs/by-name/li/libxkbfile/package.nix
index 4dd6270b4793..63b22e733bda 100644
--- a/pkgs/by-name/li/libxkbfile/package.nix
+++ b/pkgs/by-name/li/libxkbfile/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "XKB file handling routines";
     longDescription = ''
