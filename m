From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharp-ls: 0.28.0 -> 0.29.0
Date: Wed, 18 Nov 2026 10:06:59 +0000
Message-ID: <589867.patch.60e52e914cab@nixpkgs.nixlore.dev>
In-Reply-To: <589867@nixpkgs.nixlore.dev>
References: <589867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589867/commits/60e52e914cabcae89a39e6a4f328f34a2ac7486c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.28.0...0.29.0

Changelog: https://github.com/razzmatazz/csharp-language-server/releases/tag/0.29.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index e97883b51ddb..a4fedbfec555 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 let
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
 in
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "csharp-ls";
-  version = "0.28.0";
+  version = "0.29.0";
 
-  nugetHash = "sha256-j4FeTyJnQQaoJEvroH5LSwYuMVKOQEqoSJMS7/uMDgw=";
+  nugetHash = "sha256-RhvzBw2WViVNH4gfZIRQKJF46geyYvWqOe8OdE6RxUM=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
