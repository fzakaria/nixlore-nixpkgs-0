From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-ef: 10.0.9 -> 11.0.0
Date: Thu, 03 Dec 2026 06:59:31 +0000
Message-ID: <596931.patch.a977a86482f6@nixpkgs.nixlore.dev>
In-Reply-To: <596931@nixpkgs.nixlore.dev>
References: <596931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596931/commits/a977a86482f6dc8651ca98fea15ecf0c3a27db7b
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-ef/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-ef/package.nix b/pkgs/by-name/do/dotnet-ef/package.nix
index 7459d02e341b..8cc2a6529522 100644
--- a/pkgs/by-name/do/dotnet-ef/package.nix
+++ b/pkgs/by-name/do/dotnet-ef/package.nix
@@ -6,11 +6,11 @@
 
 buildDotnetGlobalTool {
   pname = "dotnet-ef";
-  version = "10.0.9";
+  version = "11.0.0";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
-
-  nugetHash = "sha256-RqYc9rMfGI88Xo/kNMYbqzbfv4iyTFTk/I/RFLIJ3XM=";
+  dotnet-runtime = dotnetCorePackages.sdk_10_0;
+  nugetHash = "sha256-ACGTUBZNqrRtk6oa64UoKzhCs3P0MxXdQdqKcSNAp2Q=";
 
   meta = {
     description = "Tools to help with design-time development tasks";
