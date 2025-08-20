From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: 1.12.10 -> 1.12.12
Date: Wed, 20 Aug 2025 07:12:35 +0000
Message-ID: <435194.patch.f15d572a7806@nixpkgs.nixlore.dev>
In-Reply-To: <435194@nixpkgs.nixlore.dev>
References: <435194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435194/commits/f15d572a7806abd399cc7c9a6d504f5a46e43248
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vencord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index e6db9e23d6fc..4ae992b9c15d 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
-  version = "1.12.10";
+  version = "1.12.12";
 
   src = fetchFromGitHub {
     owner = "Vendicated";
     repo = "Vencord";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1id5efh9Zr2hpLnLAej2EMDQHpjdM7U5ZZBDE2p5Ljc=";
+    hash = "sha256-44Jiel/Y8ueZkZW0BFltgxrvSKkWmeKs8zVgFBJU+BI=";
   };
 
   pnpmDeps = pnpm_10.fetchDeps {
