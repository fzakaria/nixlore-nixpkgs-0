From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] networkmanager-sstp: fix build with withGnome set to false
Date: Mon, 07 Dec 2026 10:12:11 +0000
Message-ID: <598690.patch.f8d86f250a98@nixpkgs.nixlore.dev>
In-Reply-To: <598690@nixpkgs.nixlore.dev>
References: <598690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598690/commits/f8d86f250a98c29bff699784ade3af91d20de7d5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-sstp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
index 9e73522e7b94..81f5dfb7b1d6 100644
--- a/pkgs/by-name/ne/networkmanager-sstp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-sstp/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    glib
     sstp
     networkmanager
     ppp
