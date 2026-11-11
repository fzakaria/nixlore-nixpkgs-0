From: "jihoo" <134384139+jihoo12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] shady: fix formatting
Date: Wed, 11 Nov 2026 12:56:13 +0000
Message-ID: <586700.patch.fe934a08888a@nixpkgs.nixlore.dev>
In-Reply-To: <586700@nixpkgs.nixlore.dev>
References: <586700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586700/commits/fe934a08888a200d1c25e8a1631fad53ce4f2674
X-GitHub-Login: jihoo12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shady/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shady/package.nix b/pkgs/by-name/sh/shady/package.nix
index 11ffcb27160e..e966b463c0da 100644
--- a/pkgs/by-name/sh/shady/package.nix
+++ b/pkgs/by-name/sh/shady/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     fontconfig
   ];
+
   mesonFlags = [
     (lib.mesonBool "installed_data" true)
     # Provide a fallback cursor theme for systems without one installed.
