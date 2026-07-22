From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-ef: 10.0.9 -> 11.0.0
Date: Wed, 22 Jul 2026 16:43:05 +0000
Message-ID: <544608.patch.bb151ed1de13@nixpkgs.nixlore.dev>
In-Reply-To: <544608@nixpkgs.nixlore.dev>
References: <544608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544608/commits/bb151ed1de139e4028dc541fe023a9772afba3ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-ef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-ef/package.nix b/pkgs/by-name/do/dotnet-ef/package.nix
index 7459d02e341b..9b57bde3a05e 100644
--- a/pkgs/by-name/do/dotnet-ef/package.nix
+++ b/pkgs/by-name/do/dotnet-ef/package.nix
@@ -6,11 +6,11 @@
 
 buildDotnetGlobalTool {
   pname = "dotnet-ef";
-  version = "10.0.9";
+  version = "11.0.0";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
-  nugetHash = "sha256-RqYc9rMfGI88Xo/kNMYbqzbfv4iyTFTk/I/RFLIJ3XM=";
+  nugetHash = "sha256-ACGTUBZNqrRtk6oa64UoKzhCs3P0MxXdQdqKcSNAp2Q=";
 
   meta = {
     description = "Tools to help with design-time development tasks";
