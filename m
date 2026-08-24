From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-systemd: 1.1.0 -> 1.1.2
Date: Mon, 24 Aug 2026 19:21:57 +0000
Message-ID: <556170.patch.48ba7ff37e17@nixpkgs.nixlore.dev>
In-Reply-To: <556170@nixpkgs.nixlore.dev>
References: <556170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556170/commits/48ba7ff37e1796dddb38566813ebf623903fa12e
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-systemd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-systemd/package.nix b/pkgs/by-name/ro/rofi-systemd/package.nix
index b99966edcb62..60bfcb8e08a2 100644
--- a/pkgs/by-name/ro/rofi-systemd/package.nix
+++ b/pkgs/by-name/ro/rofi-systemd/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rofi-systemd";
-  version = "1.1.0";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "colonelpanic8";
     repo = "rofi-systemd";
     tag = "v${version}";
-    sha256 = "1zwbw119mblp5b6dj4h92fi0y2ymimlgh4bawi5ks2051hpq6c1a";
+    sha256 = "sha256-Ry7GRd1e5OvkfB9O0QWtd+cMpmU1qv6kYQ/wx01lrI0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
