From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fable: 5.26.0 -> 5.27.0
Date: Sun, 15 Nov 2026 22:06:31 +0000
Message-ID: <588774.patch.08723f221485@nixpkgs.nixlore.dev>
In-Reply-To: <588774@nixpkgs.nixlore.dev>
References: <588774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588774/commits/08723f221485ef974c32093969c8bbfcb04289dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fable/package.nix b/pkgs/by-name/fa/fable/package.nix
index 7b2691554950..60bd50c828d0 100644
--- a/pkgs/by-name/fa/fable/package.nix
+++ b/pkgs/by-name/fa/fable/package.nix
@@ -7,9 +7,9 @@
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "fable";
-  version = "5.26.0";
+  version = "5.27.0";
 
-  nugetHash = "sha256-kVXzAV7CfJcZdV3IzQ4VX1N/sf2dG5c5ki4DlM+sLNM=";
+  nugetHash = "sha256-tr1PXp+qym/d/ra07T+6ozWMItemg2cK2RJ01NBsKrY=";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
