From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixman: enable structuredAttrs
Date: Wed, 21 Oct 2026 21:29:18 +0000
Message-ID: <577027.patch.869e624489cc@nixpkgs.nixlore.dev>
In-Reply-To: <577027@nixpkgs.nixlore.dev>
References: <577027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577027/commits/869e624489cc2491b70012f8c8ce63217b25072e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pixman/package.nix b/pkgs/by-name/pi/pixman/package.nix
index 2427077f19a1..93ebc40fffad 100644
--- a/pkgs/by-name/pi/pixman/package.nix
+++ b/pkgs/by-name/pi/pixman/package.nix
@@ -89,6 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://pixman.org";
     description = "Low-level library for pixel manipulation";
