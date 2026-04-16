From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: 3.12.0 -> 3.15.2
Date: Thu, 16 Apr 2026 09:59:06 +0000
Message-ID: <510545.patch.b07d8e10d842@nixpkgs.nixlore.dev>
In-Reply-To: <510545@nixpkgs.nixlore.dev>
References: <510545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510545/commits/b07d8e10d84279df9f745e912e18b49297ae521d
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 8200c4b38e1e..b1153ba1172d 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -12,12 +12,12 @@
 }:
 
 let
-  version = "3.12.0";
+  version = "3.15.2";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-HjXEoLrjmf4ZfBm6/7f5SJzH7nHSKiMOOMRVrYW0vKY=";
+    hash = "sha256-VYcLvfiepD8DrdhXDue78q6u+1eOkGTJtdXSMyKmPyg=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
