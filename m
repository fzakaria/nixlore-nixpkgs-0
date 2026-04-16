From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharp-ls: 0.23.0 -> 0.24.0
Date: Thu, 16 Apr 2026 14:54:02 +0000
Message-ID: <510614.patch.eda058436b6b@nixpkgs.nixlore.dev>
In-Reply-To: <510614@nixpkgs.nixlore.dev>
References: <510614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510614/commits/eda058436b6bc3676e04605d113d9b2db95f1af4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.23.0...0.24.0

Changelog:
https://github.com/razzmatazz/csharp-language-server/releases/tag/0.24.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index c704f642c749..681092b9628d 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -11,9 +11,9 @@ in
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "csharp-ls";
-  version = "0.23.0";
+  version = "0.24.0";
 
-  nugetHash = "sha256-kaHjd23JFI30dbGvH0up6zFUe0rierF+uD7rpnWqO1M=";
+  nugetHash = "sha256-hpLTqgxwXiycfTaSd3nliS1quNB3VHLpSDBo+V18a9A=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
