From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_20: 20.19.5 -> 20.19.6
Date: Fri, 28 Nov 2025 13:15:30 +0000
Message-ID: <465938.patch.28afd5850c43@nixpkgs.nixlore.dev>
In-Reply-To: <465938@nixpkgs.nixlore.dev>
References: <465938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465938/commits/28afd5850c433674b897561a20146a5c576d7570
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e84845a184ca3d7c3502d360fbe6d0522e06109f)
---
 pkgs/development/web/nodejs/v20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index 5afc4cc04b75..a71eb5ce3f28 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -34,8 +34,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "20.19.5";
-  sha256 = "230c899f4e2489c4b8d2232edd6cc02f384fb2397c2a246a22e415837ee5da51";
+  version = "20.19.6";
+  sha256 = "2026f9ff52c286d7c7d99932b21be313d1736aea524c5aff1748d41ab0bd9a20";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
