From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.9.22.0 -> 0.10.1.0
Date: Wed, 09 Dec 2026 22:07:11 +0000
Message-ID: <600048.patch.f25c90903976@nixpkgs.nixlore.dev>
In-Reply-To: <600048@nixpkgs.nixlore.dev>
References: <600048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600048/commits/f25c90903976a408472c59820135a3f1843c3629
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index f7fedb8b95c1..baaacdfa807d 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.9.22.0",
-  hash ? "sha256-hQLyYRY3czwGBRszRsYuueOZfCd6j7PinYlbXQRb0Ho=",
+  version ? "0.10.1.0",
+  hash ? "sha256-4eDMt9vWAVnH9TTL+qsPfh7mgaaf0D6opaxSZ9iRN0Y=",
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
