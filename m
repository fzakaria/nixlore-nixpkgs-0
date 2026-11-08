From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lapce: use system libgit2
Date: Sun, 08 Nov 2026 12:10:20 +0000
Message-ID: <584918.patch.ff9718d536c3@nixpkgs.nixlore.dev>
In-Reply-To: <584918@nixpkgs.nixlore.dev>
References: <584918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584918/commits/ff9718d536c3ee0c0b7ee6d4befac0fc6df73792
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/la/lapce/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lapce/package.nix b/pkgs/by-name/la/lapce/package.nix
index c4d0d084ae36..3e9b4a9fab78 100644
--- a/pkgs/by-name/la/lapce/package.nix
+++ b/pkgs/by-name/la/lapce/package.nix
@@ -12,6 +12,7 @@
   glib,
   gtk3,
   openssl,
+  libgit2,
   libGL,
   libxkbcommon,
   wrapGAppsHook3,
@@ -76,6 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ++ [
       glib
       gtk3
+      libgit2
       openssl
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
