From: "Emilio Ziniades" <emilioziniades@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-outdated: use selected SDK at runtime
Date: Thu, 12 Nov 2026 14:51:14 +0000
Message-ID: <587224.patch.c1f49d54ab71@nixpkgs.nixlore.dev>
In-Reply-To: <587224@nixpkgs.nixlore.dev>
References: <587224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587224/commits/c1f49d54ab710ed1402f4646408dfa508eed7a83
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-outdated/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/dotnet-outdated/package.nix b/pkgs/by-name/do/dotnet-outdated/package.nix
index 967c6c419b02..5b7654d74a6f 100644
--- a/pkgs/by-name/do/dotnet-outdated/package.nix
+++ b/pkgs/by-name/do/dotnet-outdated/package.nix
@@ -9,6 +9,7 @@ buildDotnetGlobalTool rec {
   version = "4.9.0";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnet-sdk;
 
   nugetHash = "sha256-NnOJmBB/Qq0RS8CQ7dRS4pCarYUW8FZYBmvplDigyJQ=";
 
