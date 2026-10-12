From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openjpeg: add cpe
Date: Mon, 12 Oct 2026 10:47:55 +0000
Message-ID: <573146.patch.a0af7b26ccb8@nixpkgs.nixlore.dev>
In-Reply-To: <573146@nixpkgs.nixlore.dev>
References: <573146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573146/commits/a0af7b26ccb8ad4d2064059ae70619c73b5ea455
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjpeg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index a0a887cfdd38..4f6319084e2f 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -127,5 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.all;
     changelog = "https://github.com/uclouvain/openjpeg/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "uclouvain" finalAttrs.version;
   };
 })
