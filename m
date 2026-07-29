From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] nixos-vars: remove age from devshell
Date: Wed, 29 Jul 2026 18:52:24 +0000
Message-ID: <547171.patch.9dd8e79fd396@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/9dd8e79fd3960f49e993eeb6b5053cdcada337a1
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
index fdee175cb622..080294f0d470 100644
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -29,7 +29,6 @@ python3Packages.buildPythonApplication {
       python3
       bubblewrap
       ruff
-      age # Here to ease playing with the age backend
     ];
   };
 
