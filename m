From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transito: depend on libxcb independently of libX11 propagating it
Date: Wed, 10 Sep 2025 20:02:31 +0000
Message-ID: <441872.patch.86ce7b0e78c9@nixpkgs.nixlore.dev>
In-Reply-To: <441872@nixpkgs.nixlore.dev>
References: <441872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441872/commits/86ce7b0e78c9d032eb0b5113c4cd396594c07aaa
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transito/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
index aabfb8d92745..6104811a22df 100644
--- a/pkgs/by-name/tr/transito/package.nix
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -32,6 +32,7 @@ buildGoModule rec {
     xorg.libX11
     xorg.libXcursor
     xorg.libXfixes
+    xorg.libxcb
     libGL
     sqlite
   ];
