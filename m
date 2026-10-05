From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.24.2663 -> 0.24.2793
Date: Mon, 05 Oct 2026 08:53:01 +0000
Message-ID: <570435.patch.895fe31c3fda@nixpkgs.nixlore.dev>
In-Reply-To: <570435@nixpkgs.nixlore.dev>
References: <570435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570435/commits/895fe31c3fdabf3752111c8861a5e8db9adcae54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jackett/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jackett/package.nix b/pkgs/by-name/ja/jackett/package.nix
index d3d3e0fee9e2..11ef44289c22 100644
--- a/pkgs/by-name/ja/jackett/package.nix
+++ b/pkgs/by-name/ja/jackett/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jackett";
-  version = "0.24.2663";
+  version = "0.24.2793";
 
   src = fetchFromGitHub {
     owner = "jackett";
     repo = "jackett";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zPPEFitw2g68EjUql8m7Ad+nFHAmTAC9bB6rmMb0d3w=";
+    hash = "sha256-sukqI4c05fpZS/wqDpvwiQ4AtCQtgm+ifGo3/lQJYxc=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
