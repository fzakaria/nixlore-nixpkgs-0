From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] photocraft: enable __structuredAttrs
Date: Wed, 07 Oct 2026 16:46:40 +0000
Message-ID: <571416.patch.85c007e26fb2@nixpkgs.nixlore.dev>
In-Reply-To: <571416@nixpkgs.nixlore.dev>
References: <571416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571416/commits/85c007e26fb263fd94a6547111a87cebe4e310b5
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by nixpkgs-vet (NPV-166).

Assisted-by: Cursor (Composer 2.5)
---
 pkgs/by-name/ph/photocraft/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index 2549afbe3815..0fc736ea6fa8 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -19,6 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "photocraft";
   version = "0.3.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "photocraft";
