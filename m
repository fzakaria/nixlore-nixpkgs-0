From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtl: 0.8.0 -> 0.8.2
Date: Thu, 09 Oct 2025 12:39:16 +0000
Message-ID: <450267.patch.a0ca378cedc7@nixpkgs.nixlore.dev>
In-Reply-To: <450267@nixpkgs.nixlore.dev>
References: <450267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450267/commits/a0ca378cedc723f751df1d7b785b316f4d19a62d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xtl/package.nix b/pkgs/by-name/xt/xtl/package.nix
index ec5195a7bb7b..1594b2bc4aea 100644
--- a/pkgs/by-name/xt/xtl/package.nix
+++ b/pkgs/by-name/xt/xtl/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xtl";
-  version = "0.8.0";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "xtensor-stack";
     repo = "xtl";
     tag = finalAttrs.version;
-    hash = "sha256-hhXM2fG3Yl4KeEJlOAcNPVLJjKy9vFlI63lhbmIAsT8=";
+    hash = "sha256-Ob9MCfWpfUwlBD3gs9JiqJ+JVsVByaTlSfawmQrnvSw=";
   };
 
   nativeBuildInputs = [ cmake ];
