From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wayland-protocols: enable structuredAttrs
Date: Sat, 21 Nov 2026 14:41:08 +0000
Message-ID: <591344.patch.7e7533429b19@nixpkgs.nixlore.dev>
In-Reply-To: <591344@nixpkgs.nixlore.dev>
References: <591344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591344/commits/7e7533429b199fa349a0b6e1b2e095a8390a8dab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-protocols/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayland-protocols/package.nix b/pkgs/by-name/wa/wayland-protocols/package.nix
index 37bb14ecce2b..9eb9ff0857b8 100644
--- a/pkgs/by-name/wa/wayland-protocols/package.nix
+++ b/pkgs/by-name/wa/wayland-protocols/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [ "-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Wayland protocol extensions";
     longDescription = ''
