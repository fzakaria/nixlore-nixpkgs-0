From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixman: enable strictDeps
Date: Wed, 21 Oct 2026 21:29:17 +0000
Message-ID: <577027.patch.84165be990e5@nixpkgs.nixlore.dev>
In-Reply-To: <577027@nixpkgs.nixlore.dev>
References: <577027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577027/commits/84165be990e59eab7ef7f02e1133babaf465bb30
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pixman/package.nix b/pkgs/by-name/pi/pixman/package.nix
index f9e469ede120..2427077f19a1 100644
--- a/pkgs/by-name/pi/pixman/package.nix
+++ b/pkgs/by-name/pi/pixman/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libpng ];
 
+  strictDeps = true;
+
   # Default "enabled" value attempts to enable CPU features on all
   # architectures and requires used to disable them:
   #   https://gitlab.freedesktop.org/pixman/pixman/-/issues/88
