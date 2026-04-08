From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharp-ls: 0.22.0 -> 0.23.0
Date: Wed, 08 Apr 2026 16:40:40 +0000
Message-ID: <507997.patch.2047b739a89a@nixpkgs.nixlore.dev>
In-Reply-To: <507997@nixpkgs.nixlore.dev>
References: <507997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507997/commits/2047b739a89ad07e7925c9d151ce740b84d45127
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.22.0...0.23.0

Changelog:
https://github.com/razzmatazz/csharp-language-server/releases/tag/0.23.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index f1b2122d502d..c704f642c749 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -11,9 +11,9 @@ in
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "csharp-ls";
-  version = "0.22.0";
+  version = "0.23.0";
 
-  nugetHash = "sha256-11ysfIiYnQG1vpfvmUWHuCR//rOLfYVRoQWedThojqc=";
+  nugetHash = "sha256-kaHjd23JFI30dbGvH0up6zFUe0rierF+uD7rpnWqO1M=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
