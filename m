From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sooperlooper: move CPPFLAGS into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:46:54 +0000
Message-ID: <492209.patch.d4af80cb4be4@nixpkgs.nixlore.dev>
In-Reply-To: <492209@nixpkgs.nixlore.dev>
References: <492209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492209/commits/d4af80cb4be478086b3b78cc1288d4e85b66353a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sooperlooper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sooperlooper/package.nix b/pkgs/by-name/so/sooperlooper/package.nix
index c849da803959..0644d475067a 100644
--- a/pkgs/by-name/so/sooperlooper/package.nix
+++ b/pkgs/by-name/so/sooperlooper/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # see https://bugs.gentoo.org/925275
-  CPPFLAGS = "-fpermissive";
+  env.CPPFLAGS = "-fpermissive";
 
   enableParallelBuilding = true;
 
