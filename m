From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharp-ls: 0.20.0 -> 0.21.0
Date: Fri, 02 Jan 2026 20:07:47 +0000
Message-ID: <476352.patch.363c996b6d75@nixpkgs.nixlore.dev>
In-Reply-To: <476352@nixpkgs.nixlore.dev>
References: <476352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476352/commits/363c996b6d752524bfdcf8bbf0bae5df6a2c00cf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.20.0...0.21.0

Changelog:
https://github.com/razzmatazz/csharp-language-server/releases/tag/0.21.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index 5a3bb73c571a..fa60764f1238 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 let
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 in
 
 buildDotnetGlobalTool rec {
   pname = "csharp-ls";
-  version = "0.20.0";
+  version = "0.21.0";
 
-  nugetHash = "sha256-OqapGZCn4q8SZZh5Nj8GLaxcZoNdMOeNVPw43bxMEg0=";
+  nugetHash = "sha256-XFzTJ7UWaFQEmFmdY/zY4zjKZaKK9aUq4Zbt3h+19bg=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
