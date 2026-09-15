From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharp-ls: 0.27.0 -> 0.28.0
Date: Tue, 15 Sep 2026 08:46:41 +0000
Message-ID: <563515.patch.4b280ddd1957@nixpkgs.nixlore.dev>
In-Reply-To: <563515@nixpkgs.nixlore.dev>
References: <563515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563515/commits/4b280ddd19573c57d160df78c8be6dd75bf4afbd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.27.0...0.28.0

Changelog: https://github.com/razzmatazz/csharp-language-server/releases/tag/0.28.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index b4d236c836be..e97883b51ddb 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -11,9 +11,9 @@ in
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "csharp-ls";
-  version = "0.27.0";
+  version = "0.28.0";
 
-  nugetHash = "sha256-pJo01GZOT7pHgctQ1TfvrRdxOTgoNw4y7OP+deK87a8=";
+  nugetHash = "sha256-j4FeTyJnQQaoJEvroH5LSwYuMVKOQEqoSJMS7/uMDgw=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
