From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossmacro-daemon: 1.1.0 -> 1.2.0-pre.1
Date: Tue, 19 May 2026 15:55:19 +0000
Message-ID: <521980.patch.9e1a5b4d4c83@nixpkgs.nixlore.dev>
In-Reply-To: <521980@nixpkgs.nixlore.dev>
References: <521980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521980/commits/9e1a5b4d4c8349546d51b82b9084a36cc514989e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossmacro-daemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crossmacro-daemon/package.nix b/pkgs/by-name/cr/crossmacro-daemon/package.nix
index f9b31c295935..c84576d6a4ed 100644
--- a/pkgs/by-name/cr/crossmacro-daemon/package.nix
+++ b/pkgs/by-name/cr/crossmacro-daemon/package.nix
@@ -14,13 +14,13 @@
 
 buildDotnetModule rec {
   pname = "crossmacro-daemon";
-  version = "1.1.0";
+  version = "1.2.0-pre.1";
 
   src = fetchFromGitHub {
     owner = "alper-han";
     repo = "CrossMacro";
     tag = "v${version}";
-    hash = "sha256-M+Mat8pYeUyzomuvDdHdTHbyquTBDqrHHObVixTM3is=";
+    hash = "sha256-4ThIl5Gr9lM03b8QPJLjuKlKI/1VYz78GWsNFqcvdQs=";
   };
 
   projectFile = "src/CrossMacro.Daemon/CrossMacro.Daemon.csproj";
