From: "Quinn Severs" <qsevers23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] remove prerelease
Date: Thu, 13 Nov 2025 02:26:34 +0000
Message-ID: <461120.patch.d8d833fd6238@nixpkgs.nixlore.dev>
In-Reply-To: <461120@nixpkgs.nixlore.dev>
References: <461120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461120/commits/d8d833fd623846f231545d6d918992dcd8b71680
X-GitHub-Login: qsevers23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/10/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/10/default.nix b/pkgs/development/compilers/dotnet/10/default.nix
index 4ddfa0489237..6a62a896edca 100644
--- a/pkgs/development/compilers/dotnet/10/default.nix
+++ b/pkgs/development/compilers/dotnet/10/default.nix
@@ -6,7 +6,6 @@ callPackage ../dotnet.nix {
   releaseManifestFile = ./release.json;
   releaseInfoFile = ./release-info.json;
   bootstrapSdkFile = ./bootstrap-sdk.nix;
-  allowPrerelease = true;
   depsFile = ./deps.json;
   fallbackTargetPackages = dotnetCorePackages.sdk_10_0-bin.targetPackages;
 }
