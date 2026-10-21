From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsm: enable structuredAttrs
Date: Wed, 21 Oct 2026 22:11:31 +0000
Message-ID: <577057.patch.2d10d3c80a3d@nixpkgs.nixlore.dev>
In-Reply-To: <577057@nixpkgs.nixlore.dev>
References: <577057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577057/commits/2d10d3c80a3dda0554c2fb1cc52a0af75320fc71
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsm/package.nix b/pkgs/by-name/li/libsm/package.nix
index f214efa55cc4..767ee5402f9f 100644
--- a/pkgs/by-name/li/libsm/package.nix
+++ b/pkgs/by-name/li/libsm/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X Session Management Library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libsm";
