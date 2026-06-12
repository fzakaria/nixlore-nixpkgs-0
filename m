From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharp-ls: 0.24.0 -> 0.25.0
Date: Fri, 12 Jun 2026 15:55:06 +0000
Message-ID: <531069.patch.5e8c975ae69f@nixpkgs.nixlore.dev>
In-Reply-To: <531069@nixpkgs.nixlore.dev>
References: <531069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531069/commits/5e8c975ae69f0705e7f784591bf0f95e7d1be260
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.24.0...0.25.0

Changelog:
https://github.com/razzmatazz/csharp-language-server/releases/tag/0.25.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index e93012514bf2..decfbf629b2a 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -11,9 +11,9 @@ in
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "csharp-ls";
-  version = "0.24.0";
+  version = "0.25.0";
 
-  nugetHash = "sha256-hpLTqgxwXiycfTaSd3nliS1quNB3VHLpSDBo+V18a9A=";
+  nugetHash = "sha256-w+zbCCR7ns8a5TqAOlwi5nE3AKWF9xhWG2jLmKbpzeI=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
