From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkeyboard-config: enable structuredAttrs
Date: Wed, 21 Oct 2026 22:23:15 +0000
Message-ID: <577067.patch.92fb7298986a@nixpkgs.nixlore.dev>
In-Reply-To: <577067@nixpkgs.nixlore.dev>
References: <577067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577067/commits/92fb7298986a050ca84e2385f67fcc1b0b2ba518
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkeyboard-config/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xk/xkeyboard-config/package.nix b/pkgs/by-name/xk/xkeyboard-config/package.nix
index 685de9619f8c..6853b8df194e 100644
--- a/pkgs/by-name/xk/xkeyboard-config/package.nix
+++ b/pkgs/by-name/xk/xkeyboard-config/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Provides a consistent, well-structured, database of keyboard configuration data";
     homepage = "https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config";
