From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts: 2026.09.01 -> 2026.10.01
Date: Sun, 04 Oct 2026 09:12:14 +0000
Message-ID: <570098.patch.69d1d043f6ca@nixpkgs.nixlore.dev>
In-Reply-To: <570098@nixpkgs.nixlore.dev>
References: <570098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570098/commits/69d1d043f6ca33d7aaff71f5c6cf9fb24bff0587
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
index 1aeda438b3e4..122565091b40 100644
--- a/pkgs/by-name/no/noto-fonts/package.nix
+++ b/pkgs/by-name/no/noto-fonts/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "noto-fonts${suffix}";
-  version = "2026.09.01";
+  version = "2026.10.01";
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notofonts.github.io";
     tag = "noto-monthly-release-${finalAttrs.version}";
-    hash = "sha256-dRmooEURoF0VUAn/VIfHxj3LphhxWfCj6AkxNPxrFAE=";
+    hash = "sha256-j/mjZB1OKnPrVkd3RJ1kFRBEneqvSI9qvNtYzKXANOo=";
   };
 
   nativeBuildInputs = [
