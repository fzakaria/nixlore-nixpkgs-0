From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] servo: add gnutar to darwin
Date: Sun, 26 Oct 2025 08:52:38 +0000
Message-ID: <455758.patch.87d5aa044822@nixpkgs.nixlore.dev>
In-Reply-To: <455758@nixpkgs.nixlore.dev>
References: <455758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455758/commits/87d5aa04482226faea0e39e257915dce03483a04
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 1cae4d18b1f0..1b0ec55b565d 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -27,6 +27,7 @@
   apple-sdk_14,
   fontconfig,
   freetype,
+  gnutar,
   gst_all_1,
   harfbuzz,
   libGL,
@@ -146,6 +147,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
     apple-sdk_14
+    gnutar
   ];
 
   # Builds with additional features for aarch64, see https://github.com/servo/servo/issues/36819
