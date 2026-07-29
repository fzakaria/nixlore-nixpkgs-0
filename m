From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devd: fix version
Date: Wed, 29 Jul 2026 02:05:46 +0000
Message-ID: <546919.patch.1af89da3856b@nixpkgs.nixlore.dev>
In-Reply-To: <546919@nixpkgs.nixlore.dev>
References: <546919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546919/commits/1af89da3856b5a4a2bfa4ee7e9bb6fc872070aa5
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/devd/package.nix b/pkgs/by-name/de/devd/package.nix
index 61a2419cad80..1abe17aed296 100644
--- a/pkgs/by-name/de/devd/package.nix
+++ b/pkgs/by-name/de/devd/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "devd";
-  version = "unstable-2020-04-27";
+  version = "0.9-unstable-2020-04-27";
 
   src = fetchFromGitHub {
     owner = "cortesi";
