From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butane: 2.27.0 -> 2.28.0
Date: Thu, 15 Oct 2026 20:57:57 +0000
Message-ID: <574601.patch.635cfaf9fb56@nixpkgs.nixlore.dev>
In-Reply-To: <574601@nixpkgs.nixlore.dev>
References: <574601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574601/commits/635cfaf9fb5666b25e705d29c62d522b211e7555
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/butane/package.nix b/pkgs/by-name/bu/butane/package.nix
index 4a8fbd4085b4..b691b271d4db 100644
--- a/pkgs/by-name/bu/butane/package.nix
+++ b/pkgs/by-name/bu/butane/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "butane";
-  version = "2.27.0";
+  version = "2.28.0";
 
   src = fetchFromGitHub {
     owner = "coreos";
     repo = "ignition";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CjYiBcUdbfrQWpMzvKjFG53SPVkQyxbQ/8coQt7BuH8=";
+    hash = "sha256-XfqaxUEqMSbSsNrjr8A302ZKAmYr0eqRndiuMb6oqKg=";
   };
 
   vendorHash = null;
