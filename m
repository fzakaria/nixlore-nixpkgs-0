From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shared-mime-info: enable structuredAttrs
Date: Mon, 16 Nov 2026 13:40:13 +0000
Message-ID: <589020.patch.d29c35bc9660@nixpkgs.nixlore.dev>
In-Reply-To: <589020@nixpkgs.nixlore.dev>
References: <589020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589020/commits/d29c35bc9660c52acb06fe48b2dbd656b5110da4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shared-mime-info/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shared-mime-info/package.nix b/pkgs/by-name/sh/shared-mime-info/package.nix
index a09f6f40c8d2..dc4bb71fb26b 100644
--- a/pkgs/by-name/sh/shared-mime-info/package.nix
+++ b/pkgs/by-name/sh/shared-mime-info/package.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dbuild-spec=false"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Database of common MIME types";
     homepage = "http://freedesktop.org/wiki/Software/shared-mime-info";
