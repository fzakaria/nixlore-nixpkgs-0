From: "Lauri Lehtinen" <Lauri.Lehtinen21@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add missing dependency unzip
Date: Sat, 11 Jul 2026 03:43:11 +0000
Message-ID: <540607.patch.7131f0415917@nixpkgs.nixlore.dev>
In-Reply-To: <540607@nixpkgs.nixlore.dev>
References: <540607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540607/commits/7131f041591762460775685ce9357e5c79689c1b
X-GitHub-Login: lehtlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 71388456cc17..f59a771f63cc 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
         libxrandr
         xdg-utils
         p7zip
+        unzip
 
         # GTK filepicker
         gsettings-desktop-schemas
