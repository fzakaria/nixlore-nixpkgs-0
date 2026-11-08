From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] presenterm: fix build with system oniguruma
Date: Sun, 08 Nov 2026 22:48:25 +0000
Message-ID: <585162.patch.e0259c9ecf5b@nixpkgs.nixlore.dev>
In-Reply-To: <585162@nixpkgs.nixlore.dev>
References: <585162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585162/commits/e0259c9ecf5b2c54d6ccc08e78dfa5ddace4cfda
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/presenterm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
index b7833ee2d68c..0b271d086e3d 100644
--- a/pkgs/by-name/pr/presenterm/package.nix
+++ b/pkgs/by-name/pr/presenterm/package.nix
@@ -8,6 +8,8 @@
   oniguruma,
   versionCheckHook,
   nix-update-script,
+  pkg-config,
+  oniguruma,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "presenterm";
