From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] avahi: Remove unused argument
Date: Sat, 14 Nov 2026 13:06:20 +0000
Message-ID: <588164.patch.eeae166fcca9@nixpkgs.nixlore.dev>
In-Reply-To: <588164@nixpkgs.nixlore.dev>
References: <588164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588164/commits/eeae166fcca9c47d35841dd22483d0301d989289
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avahi/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index dc9b7fee4dc6..657e95317f65 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -2,7 +2,6 @@
   fetchurl,
   fetchpatch,
   lib,
-  config,
   stdenv,
   pkg-config,
   libdaemon,
