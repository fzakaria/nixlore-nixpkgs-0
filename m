From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xdg-desktop-portal-wlr: enable __structuredAttrs
Date: Thu, 29 Oct 2026 17:09:26 +0000
Message-ID: <580598.patch.f5ed9fbfc03b@nixpkgs.nixlore.dev>
In-Reply-To: <580598@nixpkgs.nixlore.dev>
References: <580598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580598/commits/f5ed9fbfc03b288d9b06e374a0ba0951897ab201
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
index 78604a6df7b3..3626e6a1583e 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
+
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
     meson
