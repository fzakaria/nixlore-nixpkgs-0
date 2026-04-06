From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] libosmo-netif: 1.6.1 -> 1.7.0
Date: Mon, 06 Apr 2026 21:15:28 +0000
Message-ID: <507380.patch.8f0f32cc29a9@nixpkgs.nixlore.dev>
In-Reply-To: <507380@nixpkgs.nixlore.dev>
References: <507380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507380/commits/8f0f32cc29a9b1d3dcb158ccff4925776fdbb7db
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libosmo-netif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libosmo-netif/package.nix b/pkgs/by-name/li/libosmo-netif/package.nix
index 55a192ed0b5b..a503f3c6cdc8 100644
--- a/pkgs/by-name/li/libosmo-netif/package.nix
+++ b/pkgs/by-name/li/libosmo-netif/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libosmo-netif";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "libosmo-netif";
     rev = finalAttrs.version;
-    hash = "sha256-0INgJV5fS6VdMsJqjlVc3lGMBdLP7cI+Ghc4WEh6AuU=";
+    hash = "sha256-4VDXqi5tK3zaCDQgsWlN34m/odgE6xWXgNaKpG0SpnU=";
   };
 
   postPatch = ''
