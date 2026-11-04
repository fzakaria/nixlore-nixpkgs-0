From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] fable: 5.23.0 -> 5.26.0
Date: Wed, 04 Nov 2026 10:08:15 +0000
Message-ID: <583126.patch.83b5b24d3186@nixpkgs.nixlore.dev>
In-Reply-To: <583126@nixpkgs.nixlore.dev>
References: <583126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583126/commits/83b5b24d31865272d0514fccbdec1b5d79af5e18
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fable/package.nix b/pkgs/by-name/fa/fable/package.nix
index 029e3208fa11..7b2691554950 100644
--- a/pkgs/by-name/fa/fable/package.nix
+++ b/pkgs/by-name/fa/fable/package.nix
@@ -7,9 +7,9 @@
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "fable";
-  version = "5.23.0";
+  version = "5.26.0";
 
-  nugetHash = "sha256-P/hhEl/fQ0pMYoMX8cqJqKK/cQM2AvgHIc9EbtcAZy0=";
+  nugetHash = "sha256-kVXzAV7CfJcZdV3IzQ4VX1N/sf2dG5c5ki4DlM+sLNM=";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
