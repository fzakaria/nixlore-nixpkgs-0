From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] azurehound: adjust setting of the relase
Date: Sun, 25 Oct 2026 18:03:20 +0000
Message-ID: <578926.patch.52332f39663a@nixpkgs.nixlore.dev>
In-Reply-To: <578926@nixpkgs.nixlore.dev>
References: <578926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578926/commits/52332f39663a965a9d082f2f43725911c99d6ad9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurehound/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index f8fec1eb33cd..2149b9431d2e 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-X=github.com/SpecterOps/AzureHound/v${(lib.versions.major finalAttrs.version)}/constants.Version=${finalAttrs.version}"
+    "-X=github.com/SpecterOps/AzureHound/v2/constants/misc.Version=${finalAttrs.version}"
   ];
 
   postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
