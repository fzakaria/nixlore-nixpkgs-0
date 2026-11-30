From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: 5.1.5 -> 5.1.7
Date: Mon, 30 Nov 2026 00:01:31 +0000
Message-ID: <595304.patch.988092a0e0e3@nixpkgs.nixlore.dev>
In-Reply-To: <595304@nixpkgs.nixlore.dev>
References: <595304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595304/commits/988092a0e0e3a200b3fa57d65e24a4289d647d2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca8d18aa9a2dc24a0e9448db67833522154f79a7)
---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index c6c3c8f03824..b930c1a07bdc 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -27,11 +27,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "5.1.5";
+  version = "5.1.7";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-e2cGU8zXK+MNlzu900nEUFvtobh7hCr3AqNB+mg3+Ko=";
+    hash = "sha256-cMsknOv5gihdRMQXBK0VJNNznVneBTSDLFdvladZU6Y=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
