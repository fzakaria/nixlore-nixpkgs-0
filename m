From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tt-system-tools: cleanup
Date: Fri, 09 Jan 2026 00:36:08 +0000
Message-ID: <478239.patch.a58fd4cf845d@nixpkgs.nixlore.dev>
In-Reply-To: <478239@nixpkgs.nixlore.dev>
References: <478239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478239/commits/a58fd4cf845dc248ebf231cd15626c5d64672378
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-system-tools/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
index c443b2ca2c2c..1932478f690d 100644
--- a/pkgs/by-name/tt/tt-system-tools/package.nix
+++ b/pkgs/by-name/tt/tt-system-tools/package.nix
@@ -3,8 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   makeWrapper,
-  # Remove "? null" once https://github.com/NixOS/nixpkgs/pull/444714 is merged
-  tt-smi ? null,
+  tt-smi,
   pstree,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
