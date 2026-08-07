From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] viewnior: fix version date
Date: Fri, 07 Aug 2026 01:26:21 +0000
Message-ID: <550063.patch.310b01830cff@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/310b01830cff79d464157a8c03ed088b97511467
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Artturin/Viewnior/commit/23ce6e5630b24509d8009f17a833ad9e59b85fab was made at 2024-10-19
---
 pkgs/by-name/vi/viewnior/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/viewnior/package.nix b/pkgs/by-name/vi/viewnior/package.nix
index ab06f10d4cfb..0b3cf53a6f49 100644
--- a/pkgs/by-name/vi/viewnior/package.nix
+++ b/pkgs/by-name/vi/viewnior/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation {
   pname = "viewnior-gtk3";
-  version = "1.8-unstable-2023-11-23";
+  version = "1.8-unstable-2024-10-19";
 
   src = fetchFromGitHub {
     #owner = "hellosiyan";
