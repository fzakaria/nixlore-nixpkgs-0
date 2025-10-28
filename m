From: "Schuyler Cebulskie" <Gawdl3y@gawdl3y.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add dependencies for old editors
Date: Tue, 28 Oct 2025 13:47:43 +0000
Message-ID: <456458.patch.f0860a1f8be1@nixpkgs.nixlore.dev>
In-Reply-To: <456458@nixpkgs.nixlore.dev>
References: <456458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456458/commits/f0860a1f8be118297175c4493727b86a34693f6d
X-GitHub-Login: Gawdl3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index fa3a623aeeef..c4f9ead5877a 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -94,9 +94,13 @@ stdenv.mkDerivation rec {
         libglvnd # provides ligbl
         xorg.libX11
         xorg.libXcursor
+        xorg.libXi
+        xorg.libXrender
+        gnome2.GConf
         glib
         gdk-pixbuf
         libxml2_13
+        libcap
         zlib
         clang
         git # for git-based packages in unity package manager
