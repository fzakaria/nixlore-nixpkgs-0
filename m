From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastfetch: disable nixpkgs-update
Date: Fri, 26 Jun 2026 14:22:00 +0000
Message-ID: <535694.patch.ed7dbc164939@nixpkgs.nixlore.dev>
In-Reply-To: <535694@nixpkgs.nixlore.dev>
References: <535694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535694/commits/ed7dbc164939775d2771fdc1accb4865d3772384
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastfetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index ba8376d93071..1225fda67242 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -162,7 +162,7 @@ in
 runCommand "fastfetch-${unwrapped.version}"
   {
     pname = "fastfetch";
-    inherit (unwrapped) version;
+    inherit (unwrapped) version; # nixpkgs-update: no auto update
 
     strictDeps = true;
     __structuredAttrs = true;
