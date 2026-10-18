From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpkgconf: enable strictDeps
Date: Sun, 18 Oct 2026 12:14:13 +0000
Message-ID: <575588.patch.f4a035900eb0@nixpkgs.nixlore.dev>
In-Reply-To: <575588@nixpkgs.nixlore.dev>
References: <575588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575588/commits/f4a035900eb0029ec25426adbe3c3d8e305493be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpkgconf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index 8765b41a3875..47244ec5517a 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     removeReferencesTo
   ];
 
+  strictDeps = true;
+
   # Debian has outputs like these too
   # (https://packages.debian.org/source/bullseye/pkgconf), so it is safe to
   # remove those references
