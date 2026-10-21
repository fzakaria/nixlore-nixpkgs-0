From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkbcomp: enable structuredAttrs
Date: Wed, 21 Oct 2026 22:25:56 +0000
Message-ID: <577070.patch.87fb516afd6f@nixpkgs.nixlore.dev>
In-Reply-To: <577070@nixpkgs.nixlore.dev>
References: <577070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577070/commits/87fb516afd6ff93cd95144cd89880476c97f2e29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkbcomp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xk/xkbcomp/package.nix b/pkgs/by-name/xk/xkbcomp/package.nix
index 24cf1311e7b1..0c2ee133d02f 100644
--- a/pkgs/by-name/xk/xkbcomp/package.nix
+++ b/pkgs/by-name/xk/xkbcomp/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "XKB keyboard description compiler";
     homepage = "https://gitlab.freedesktop.org/xorg/app/xkbcomp";
