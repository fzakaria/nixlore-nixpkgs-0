From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsoup_3: enable structuredAttrs
Date: Mon, 07 Sep 2026 22:43:13 +0000
Message-ID: <561067.patch.171d4b6f9872@nixpkgs.nixlore.dev>
In-Reply-To: <561067@nixpkgs.nixlore.dev>
References: <561067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561067/commits/171d4b6f9872980543ffa963f351622002b2e58b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsoup_3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsoup_3/package.nix b/pkgs/by-name/li/libsoup_3/package.nix
index 7e77196bd4c4..db43835562b1 100644
--- a/pkgs/by-name/li/libsoup_3/package.nix
+++ b/pkgs/by-name/li/libsoup_3/package.nix
@@ -189,6 +189,8 @@ stdenv.mkDerivation rec {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "HTTP client/server library for GNOME";
     homepage = "https://gitlab.gnome.org/GNOME/libsoup";
