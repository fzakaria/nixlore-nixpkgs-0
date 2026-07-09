From: "Bernelius" <54585616+bernelius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove empty line
Date: Thu, 09 Jul 2026 21:49:56 +0000
Message-ID: <540119.patch.83bb5754468a@nixpkgs.nixlore.dev>
In-Reply-To: <540119@nixpkgs.nixlore.dev>
References: <540119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540119/commits/83bb5754468ac8246abd10da4edf770f7b02df7e
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed an empty line before dotnet-sdk and dotnet-runtime.
---
 pkgs/by-name/re/recyclarr/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index fbef25a3fca4..b8e26de3e16d 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -41,7 +41,6 @@ buildDotnetModule (finalAttrs: {
     "-p:DisableGitVersionTask=true"
   ];
 
-
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
