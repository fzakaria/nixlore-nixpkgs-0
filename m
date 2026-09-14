From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luit: enable structuredAttrs
Date: Mon, 14 Sep 2026 12:05:50 +0000
Message-ID: <563187.patch.70f533105ebe@nixpkgs.nixlore.dev>
In-Reply-To: <563187@nixpkgs.nixlore.dev>
References: <563187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563187/commits/70f533105ebe9315ad64afdbee10a1ff1bcc8dd1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lu/luit/package.nix b/pkgs/by-name/lu/luit/package.nix
index 86cc09527242..765a34ecf46f 100644
--- a/pkgs/by-name/lu/luit/package.nix
+++ b/pkgs/by-name/lu/luit/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     update-source-version luit "$version"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Filter between an arbitrary application and a UTF-8 terminal emulator converting the output and input between the locale's encoding and UTF-8";
     homepage = "https://invisible-island.net/luit/";
