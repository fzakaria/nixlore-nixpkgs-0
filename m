From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.gtk3: fix build, add missing dependencies
Date: Fri, 12 Sep 2025 12:02:08 +0000
Message-ID: <442352.patch.bd8a83a747c6@nixpkgs.nixlore.dev>
In-Reply-To: <442352@nixpkgs.nixlore.dev>
References: <442352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442352/commits/bd8a83a747c6c1a4d475fbafaef93cd239093182
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index c4adafb51c8e..cda51cac1213 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -46,6 +46,10 @@
   tzdata,
   icu,
   libffi,
+  libdeflate,
+  xz,
+  zstd,
+  libwebp,
   cmake,
   libssh2,
   openssl,
@@ -548,6 +552,10 @@ in
       fribidi
       gobject-introspection
       gtk3
+      libdeflate
+      xz
+      libwebp
+      zstd
       cairo
       harfbuzz
       lerc
