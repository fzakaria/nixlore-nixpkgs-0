From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fable: 5.18.0 -> 5.20.0
Date: Sun, 11 Oct 2026 08:10:09 +0000
Message-ID: <572735.patch.f637fdcc1dc8@nixpkgs.nixlore.dev>
In-Reply-To: <572735@nixpkgs.nixlore.dev>
References: <572735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572735/commits/f637fdcc1dc802fb4c4b8c1ec7477e1b73bb8d3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fable/package.nix b/pkgs/by-name/fa/fable/package.nix
index df4d3cf7ffc2..0fbee50db548 100644
--- a/pkgs/by-name/fa/fable/package.nix
+++ b/pkgs/by-name/fa/fable/package.nix
@@ -7,9 +7,9 @@
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "fable";
-  version = "5.18.0";
+  version = "5.20.0";
 
-  nugetHash = "sha256-zaa7UJnn5IM7fhGUBmogRUDe/2rpH79UR+k6dym7kmQ=";
+  nugetHash = "sha256-sMzIlCx/XiCTqFq/3N2naZXX7HbSsq74F48D6aMDqpg=";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
