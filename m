From: "dimunyx" <botnarudumitru10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue: updated package.nix
Date: Mon, 10 Aug 2026 12:34:02 +0000
Message-ID: <551125.patch.b64e30ee7487@nixpkgs.nixlore.dev>
In-Reply-To: <551125@nixpkgs.nixlore.dev>
References: <551125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551125/commits/b64e30ee74874b980de3c10508f7def5c4091ef3
X-GitHub-Login: dimunyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
index 8f9e4962c048..8028ef0224ea 100644
--- a/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
+++ b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
@@ -8,6 +8,9 @@ stdenvNoCC.mkDerivation {
   pname = "bibata-modern-catppuccin-mocha-blue";
   version = "unstable-2026-08-10";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue/raw/refs/heads/main/pkgs/Bibata-Modern-Catppuccin-Mocha-Blue.tar.xz";
     hash = "sha256-gNdBFXAaaeRKIgYM8Nwl8X+Wupa3CLHeJ49A35/Ams8=";
