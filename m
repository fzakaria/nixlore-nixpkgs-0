From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dotnetCorePackages.fetchNupkg: add libxi to Avalonia.X11 runtime deps
Date: Mon, 02 Nov 2026 16:25:04 +0000
Message-ID: <582301.patch.53319c5f3c23@nixpkgs.nixlore.dev>
In-Reply-To: <582301@nixpkgs.nixlore.dev>
References: <582301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582301/commits/53319c5f3c2316bb72e23f4c76ffdab8e9fb17cc
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows smoother scrolling
---
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 2a1c791875aa..d528de528318 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -8,6 +8,7 @@
   libx11,
   libxcursor,
   libxext,
+  libxi,
   libxrandr,
   stdenv,
   writeText,
@@ -64,6 +65,7 @@
             "${lib.getLib libx11}" \
             "${lib.getLib libxcursor}" \
             "${lib.getLib libxext}" \
+            "${lib.getLib libxi}" \
             "${lib.getLib libxrandr}"
         '';
       }
