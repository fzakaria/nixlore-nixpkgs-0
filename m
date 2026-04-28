From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmium: fix missing dependencies libnotify for notifications libpulseaudio for device names
Date: Tue, 28 Apr 2026 16:59:36 +0000
Message-ID: <514471.patch.c32cfc9d2f13@nixpkgs.nixlore.dev>
In-Reply-To: <514471@nixpkgs.nixlore.dev>
References: <514471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514471/commits/c32cfc9d2f13cb702aa750e078448e5463e5fc58
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index 717ce1d49f33..7eb3de6fd611 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -22,6 +22,8 @@
   nss,
   nspr,
   gtk3,
+  libnotify,
+  libpulseaudio,
 }:
 
 stdenv.mkDerivation rec {
@@ -55,6 +57,8 @@ stdenv.mkDerivation rec {
     nss
     nspr
     gtk3
+    libnotify
+    libpulseaudio
   ];
 
   installPhase = ''
