From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpkgconf: run tests
Date: Mon, 30 Nov 2026 23:08:00 +0000
Message-ID: <595840.patch.a14b6ea5caac@nixpkgs.nixlore.dev>
In-Reply-To: <595840@nixpkgs.nixlore.dev>
References: <595840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595840/commits/a14b6ea5caac7b075456c20ae0eec955fc90e6d9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpkgconf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index 2f3387af8d50..343ac5c4fcb6 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  doCheck = true;
+
   # Debian has outputs like these too
   # (https://packages.debian.org/source/bullseye/pkgconf), so it is safe to
   # remove those references
