From: "ScrambeldBacon" <154401695+KY0000l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix zstd build error
Date: Mon, 09 Nov 2026 19:25:54 +0000
Message-ID: <585657.patch.f25581c0d1c3@nixpkgs.nixlore.dev>
In-Reply-To: <585657@nixpkgs.nixlore.dev>
References: <585657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585657/commits/f25581c0d1c341177ef940d40472e1f061089e7a
X-GitHub-Login: KY0000l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uk/ukmm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
index 16a6417e556d..bbbdacab85a1 100644
--- a/pkgs/by-name/uk/ukmm/package.nix
+++ b/pkgs/by-name/uk/ukmm/package.nix
@@ -12,6 +12,7 @@
   makeDesktopItem,
   copyDesktopItems,
   nix-update-script,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -38,6 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libglvnd
     libxkbcommon
     openssl
+    zstd
   ];
 
   # Force linking to libEGL, which is always dlopen()ed, and to
