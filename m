From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: Add missing dependencies for the old 2017 and 2018 releases of Unity
Date: Tue, 26 May 2026 11:52:40 +0000
Message-ID: <524422.patch.e45cb55f6e54@nixpkgs.nixlore.dev>
In-Reply-To: <524422@nixpkgs.nixlore.dev>
References: <524422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524422/commits/e45cb55f6e5471d4eb6211c6df339e42ac1d4429
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This practically reverts 3eb2467926ff0a2eb980965f8a286f7c444c7739
---
 pkgs/by-name/un/unityhub/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 029119029240..6b47fbc18012 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -105,6 +105,12 @@ stdenv.mkDerivation rec {
         harfbuzz
         vulkan-loader
 
+        # Unity Editor 2017 and 2018 specific dependencies
+        libcap
+        libGLU
+        gtk2
+        gnome2.GConf
+
         # Unity Bug Reporter specific dependencies
         libice
         libsm
