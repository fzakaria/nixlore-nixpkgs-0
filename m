From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtrans: enable structuredAttrs
Date: Sun, 18 Oct 2026 16:52:51 +0000
Message-ID: <575662.patch.f08e54ecc3c9@nixpkgs.nixlore.dev>
In-Reply-To: <575662@nixpkgs.nixlore.dev>
References: <575662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575662/commits/f08e54ecc3c9649d51cbfadc134420c271d575ee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtrans/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xt/xtrans/package.nix b/pkgs/by-name/xt/xtrans/package.nix
index 5f6a4b9b7eaa..5c7a6911425e 100644
--- a/pkgs/by-name/xt/xtrans/package.nix
+++ b/pkgs/by-name/xt/xtrans/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X Window System Protocols Transport layer shared code";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxtrans";
