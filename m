From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] ax25-apps: fix version date
Date: Fri, 07 Aug 2026 01:26:04 +0000
Message-ID: <550063.patch.9b67c45d2f31@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/9b67c45d2f312d224f249de7fca25cd61f51fe96
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/radiocatalog/ax25-apps/commit/afc4a5faa01a24c4da1d152b901066405f36adb6 was made at 2023-05-13
---
 pkgs/by-name/ax/ax25-apps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ax/ax25-apps/package.nix b/pkgs/by-name/ax/ax25-apps/package.nix
index f92d65f2051e..de7002275e1a 100644
--- a/pkgs/by-name/ax/ax25-apps/package.nix
+++ b/pkgs/by-name/ax/ax25-apps/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "ax25-apps";
-  version = "0.0.8-rc5-unstable-2021-05-13";
+  version = "0.0.8-rc5-unstable-2023-05-13";
 
   strictDeps = true;
 
