From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charp-ls: 0.19.0 -> 0.20.0
Date: Thu, 13 Nov 2025 10:32:06 +0000
Message-ID: <461202.patch.3bdbbb11faee@nixpkgs.nixlore.dev>
In-Reply-To: <461202@nixpkgs.nixlore.dev>
References: <461202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461202/commits/3bdbbb11faeee7d395ec5da1558cb908c577316c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.19.0...0.20.0

Changelog:
https://github.com/razzmatazz/csharp-language-server/releases/tag/0.20.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index 80251922c383..dfcc8738343e 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -11,9 +11,9 @@ in
 
 buildDotnetGlobalTool rec {
   pname = "csharp-ls";
-  version = "0.19.0";
+  version = "0.20.0";
 
-  nugetHash = "sha256-Xd4DTSvhOyz+pqk4bpUCAz69WG5hby5yJsd/lO6Cs/Y=";
+  nugetHash = "sha256-OqapGZCn4q8SZZh5Nj8GLaxcZoNdMOeNVPw43bxMEg0=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
