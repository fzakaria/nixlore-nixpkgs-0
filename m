From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fable: 5.20.0 -> 5.23.0
Date: Thu, 22 Oct 2026 19:38:09 +0000
Message-ID: <577508.patch.985479b890a4@nixpkgs.nixlore.dev>
In-Reply-To: <577508@nixpkgs.nixlore.dev>
References: <577508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577508/commits/985479b890a4c0cbf3bc37d38622dbda00c2381c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fable/package.nix b/pkgs/by-name/fa/fable/package.nix
index 0fbee50db548..029e3208fa11 100644
--- a/pkgs/by-name/fa/fable/package.nix
+++ b/pkgs/by-name/fa/fable/package.nix
@@ -7,9 +7,9 @@
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "fable";
-  version = "5.20.0";
+  version = "5.23.0";
 
-  nugetHash = "sha256-sMzIlCx/XiCTqFq/3N2naZXX7HbSsq74F48D6aMDqpg=";
+  nugetHash = "sha256-P/hhEl/fQ0pMYoMX8cqJqKK/cQM2AvgHIc9EbtcAZy0=";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
