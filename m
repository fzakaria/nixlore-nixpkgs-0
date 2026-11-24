From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npkill: 0.12.2-1 -> 1.0.0
Date: Tue, 24 Nov 2026 14:35:02 +0000
Message-ID: <592594.patch.c4a196dde477@nixpkgs.nixlore.dev>
In-Reply-To: <592594@nixpkgs.nixlore.dev>
References: <592594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592594/commits/c4a196dde477e782e2a5f6218e03931db3a1b94c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npkill/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npkill/package.nix b/pkgs/by-name/np/npkill/package.nix
index 02e2d0cb5e6f..1e5c989a1cb5 100644
--- a/pkgs/by-name/np/npkill/package.nix
+++ b/pkgs/by-name/np/npkill/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "npkill";
-  version = "0.12.2-1";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "voidcosmos";
     repo = "npkill";
     rev = "v${version}";
-    hash = "sha256-I0qo8sRkG9GVAA4oLDiTDsHtdrmnkdAk7QOXMWWDKmA=";
+    hash = "sha256-3Zy1hhbGueCl8ST2yR4aWOlQXf6rKtufFqlNSbPHVu0=";
   };
 
-  npmDepsHash = "sha256-scR7LF9UkDvQzAqe5TSKajr6VNrnjM2KZI7k2KLmoCc=";
+  npmDepsHash = "sha256-kIE6eSVqqBpnLzkUEZ8rSKcna39lyzh7jh4GoSKkc4M=";
 
   strictDeps = true;
 
