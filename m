From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fable: 5.27.0 -> 5.28.0
Date: Fri, 27 Nov 2026 11:00:14 +0000
Message-ID: <594061.patch.e20fd0b1a08d@nixpkgs.nixlore.dev>
In-Reply-To: <594061@nixpkgs.nixlore.dev>
References: <594061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594061/commits/e20fd0b1a08d2632d3a7cc6e0ebf70bdd04f2117
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fable/package.nix b/pkgs/by-name/fa/fable/package.nix
index 60bd50c828d0..e423facc500f 100644
--- a/pkgs/by-name/fa/fable/package.nix
+++ b/pkgs/by-name/fa/fable/package.nix
@@ -7,9 +7,9 @@
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "fable";
-  version = "5.27.0";
+  version = "5.28.0";
 
-  nugetHash = "sha256-tr1PXp+qym/d/ra07T+6ozWMItemg2cK2RJ01NBsKrY=";
+  nugetHash = "sha256-EcYiaCBEyWysP/QKegeu2nPTV3RNNZl3Q5bGuh1uk6k=";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
