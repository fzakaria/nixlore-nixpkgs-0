From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] assetripper: add changelog to meta
Date: Sat, 29 Aug 2026 18:16:37 +0000
Message-ID: <557768.patch.81c621fdba1c@nixpkgs.nixlore.dev>
In-Reply-To: <557768@nixpkgs.nixlore.dev>
References: <557768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557768/commits/81c621fdba1c4d0b3852d80a1853b2695e223cc1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added changelog URL to the package metadata.
---
 pkgs/by-name/as/assetripper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
index 446319cac7f3..2afb49b11fc1 100644
--- a/pkgs/by-name/as/assetripper/package.nix
+++ b/pkgs/by-name/as/assetripper/package.nix
@@ -73,6 +73,7 @@ buildDotnetModule (finalAttrs: {
   meta = {
     description = "Tool for extracting assets from Unity serialized files and asset bundles";
     homepage = "https://github.com/AssetRipper/AssetRipper";
+    changelog = "https://github.com/AssetRipper/AssetRipper/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     mainProgram = "AssetRipper";
     maintainers = with lib.maintainers; [
