From: "kiara" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/cr/crush/package.nix
Date: Thu, 31 Jul 2025 19:33:33 +0000
Message-ID: <429934.patch.35a804c42f2b@nixpkgs.nixlore.dev>
In-Reply-To: <429934@nixpkgs.nixlore.dev>
References: <429934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429934/commits/35a804c42f2bce60595511d17313addf0e201c22
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/cr/crush/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index 66190a460dd8..1ac64b8838a5 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule rec {
