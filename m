From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archisteamfarm: 6.3.10.3 -> 6.3.10.6
Date: Tue, 03 Nov 2026 10:03:12 +0000
Message-ID: <582623.patch.66c00088cf66@nixpkgs.nixlore.dev>
In-Reply-To: <582623@nixpkgs.nixlore.dev>
References: <582623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582623/commits/66c00088cf66a2cdb164c1b6e602f1ae4447d134
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JustArchiNET/ArchiSteamFarm/compare/6.3.10.3...6.3.10.6

Changelog: https://github.com/JustArchiNET/ArchiSteamFarm/releases/tag/6.3.10.6
(cherry picked from commit 7a175c16088789c9ed8af533e6bb98a81839e7e5)
---
 pkgs/by-name/ar/archisteamfarm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archisteamfarm/package.nix b/pkgs/by-name/ar/archisteamfarm/package.nix
index 3a0b8c0e64be..3bd453b6da21 100644
--- a/pkgs/by-name/ar/archisteamfarm/package.nix
+++ b/pkgs/by-name/ar/archisteamfarm/package.nix
@@ -21,13 +21,13 @@ in
 buildDotnetModule rec {
   pname = "archisteamfarm";
   # nixpkgs-update: no auto update
-  version = "6.3.10.3";
+  version = "6.3.10.6";
 
   src = fetchFromGitHub {
     owner = "JustArchiNET";
     repo = "ArchiSteamFarm";
     tag = version;
-    hash = "sha256-NxbTEdcgxU/vFlbwOjqyzyImlij17tXS9at8JYkaznM=";
+    hash = "sha256-SUhrXSdL+STax1kTL/J1ZjYWs+imwNZ5MQiFoJJuXO8=";
   };
 
   dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
