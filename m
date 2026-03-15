From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: pin dotnet sdk to 10_0_1xx
Date: Sun, 15 Mar 2026 21:56:26 +0000
Message-ID: <500222.patch.d785761293a7@nixpkgs.nixlore.dev>
In-Reply-To: <500222@nixpkgs.nixlore.dev>
References: <500222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500222/commits/d785761293a77bbfe990a9e03ae25e82b4a8175b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a build error when 10_0_2xx is introduced.
---
 pkgs/by-name/li/libation/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index c426bea3ddda..2fccc759b139 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -29,7 +29,7 @@ buildDotnetModule rec {
 
   env.AVALONIA_TELEMETRY_OPTOUT = "1";
 
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0_1xx;
 
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
