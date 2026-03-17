From: "ak2k" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] litestream: 0.5.9 -> 0.5.10
Date: Tue, 17 Mar 2026 02:41:06 +0000
Message-ID: <500605.patch.04d02756781d@nixpkgs.nixlore.dev>
In-Reply-To: <500605@nixpkgs.nixlore.dev>
References: <500605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500605/commits/04d02756781d79598e339807f4a1d372e3500bac
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix NixOS VM test failure caused by a WAL change detection bug
(shm mxFrame) introduced in v0.5.9 and reverted in v0.5.10.
---
 pkgs/by-name/li/litestream/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index c5c359a6f2d9..fad210501e68 100644
--- a/pkgs/by-name/li/litestream/package.nix
+++ b/pkgs/by-name/li/litestream/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "litestream";
-  version = "0.5.9";
+  version = "0.5.10";
 
   src = fetchFromGitHub {
     owner = "benbjohnson";
     repo = "litestream";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GYYg1XyLhRBaUCY6RL8xLuaPL7k8KI2WjiGI8k86AW4=";
+    hash = "sha256-xp1Ic7sF3yzpR4FgMOfx/uRp/jv/qzTgSlItOIrl2pI=";
   };
 
   ldflags = [
