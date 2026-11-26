From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lame: enable structuredAttrs
Date: Thu, 26 Nov 2026 13:10:49 +0000
Message-ID: <593617.patch.d5aa02c1225a@nixpkgs.nixlore.dev>
In-Reply-To: <593617@nixpkgs.nixlore.dev>
References: <593617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593617/commits/d5aa02c1225adc0b7dc6f11c43e16571e2907893
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lame/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lame/package.nix b/pkgs/by-name/la/lame/package.nix
index 803e74467b77..5f1d73272943 100644
--- a/pkgs/by-name/la/lame/package.nix
+++ b/pkgs/by-name/la/lame/package.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.optionalString debugSupport "--enable-debug=alot")
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "High quality MPEG Audio Layer III (MP3) encoder";
     homepage = "https://lame.sourceforge.io";
