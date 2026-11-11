From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-outdated: 4.8.1 -> 4.9.0
Date: Wed, 11 Nov 2026 21:28:18 +0000
Message-ID: <586911.patch.a6c52c3abbbc@nixpkgs.nixlore.dev>
In-Reply-To: <586911@nixpkgs.nixlore.dev>
References: <586911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586911/commits/a6c52c3abbbccee703f98dd585701b17bcf7ce94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-outdated/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-outdated/package.nix b/pkgs/by-name/do/dotnet-outdated/package.nix
index a12bbc267279..967c6c419b02 100644
--- a/pkgs/by-name/do/dotnet-outdated/package.nix
+++ b/pkgs/by-name/do/dotnet-outdated/package.nix
@@ -6,11 +6,11 @@
 buildDotnetGlobalTool rec {
   pname = "dotnet-outdated";
   nugetName = "dotnet-outdated-tool";
-  version = "4.8.1";
+  version = "4.9.0";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
-  nugetHash = "sha256-f5su1er+1wP35rrU3S+qvwfPp/C55tR7xZ4bv4z7zL0=";
+  nugetHash = "sha256-NnOJmBB/Qq0RS8CQ7dRS4pCarYUW8FZYBmvplDigyJQ=";
 
   meta = {
     description = ".NET Core global tool to display and update outdated NuGet packages in a project";
