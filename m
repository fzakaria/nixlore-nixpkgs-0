From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnet-{sdk,runtime,aspnetcore}: 8 -> 10
Date: Sat, 21 Nov 2026 18:05:44 +0000
Message-ID: <591395.patch.2e5960ce3c22@nixpkgs.nixlore.dev>
In-Reply-To: <591395@nixpkgs.nixlore.dev>
References: <591395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591395/commits/2e5960ce3c22be17271037c21c1f9f1b614a9461
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..0de1c32b4777 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -412,9 +412,9 @@ with pkgs;
   dotnet-aspnetcore_10 = dotnetCorePackages.aspnetcore_10_0;
   dotnet-aspnetcore_11 = dotnetCorePackages.aspnetcore_11_0;
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_10_0;
 
   inherit (dotnetCorePackages)
     buildDotnetModule
