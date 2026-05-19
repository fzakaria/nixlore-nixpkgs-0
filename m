From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossmacro: 1.1.0 -> 1.2.0-pre.1
Date: Tue, 19 May 2026 15:53:36 +0000
Message-ID: <521979.patch.3a48fc8452a8@nixpkgs.nixlore.dev>
In-Reply-To: <521979@nixpkgs.nixlore.dev>
References: <521979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521979/commits/3a48fc8452a85a6dea03214c3322572077765a6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossmacro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crossmacro/package.nix b/pkgs/by-name/cr/crossmacro/package.nix
index 57037dfba893..53d63413b5e6 100644
--- a/pkgs/by-name/cr/crossmacro/package.nix
+++ b/pkgs/by-name/cr/crossmacro/package.nix
@@ -27,13 +27,13 @@
 
 buildDotnetModule rec {
   pname = "crossmacro";
-  version = "1.1.0";
+  version = "1.2.0-pre.1";
 
   src = fetchFromGitHub {
     owner = "alper-han";
     repo = "CrossMacro";
     tag = "v${version}";
-    hash = "sha256-M+Mat8pYeUyzomuvDdHdTHbyquTBDqrHHObVixTM3is=";
+    hash = "sha256-4ThIl5Gr9lM03b8QPJLjuKlKI/1VYz78GWsNFqcvdQs=";
   };
 
   projectFile = "src/CrossMacro.UI.Linux/CrossMacro.UI.Linux.csproj";
