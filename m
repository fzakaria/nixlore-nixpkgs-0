From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dotnetCorePackages.fetchNupkg: add libxfixes to Avalonia.X11 runtime deps
Date: Mon, 02 Nov 2026 16:25:05 +0000
Message-ID: <582301.patch.b36268587ef8@nixpkgs.nixlore.dev>
In-Reply-To: <582301@nixpkgs.nixlore.dev>
References: <582301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582301/commits/b36268587ef8369d9e19b0d574a9b28014247feb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index d528de528318..391fbd2379a0 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -8,6 +8,7 @@
   libx11,
   libxcursor,
   libxext,
+  libxfixes,
   libxi,
   libxrandr,
   stdenv,
@@ -65,6 +66,7 @@
             "${lib.getLib libx11}" \
             "${lib.getLib libxcursor}" \
             "${lib.getLib libxext}" \
+            "${lib.getLib libxfixes}" \
             "${lib.getLib libxi}" \
             "${lib.getLib libxrandr}"
         '';
