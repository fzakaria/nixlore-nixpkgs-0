From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jj-pre-push: remove unused fetchpatch2 import
Date: Thu, 29 Jan 2026 21:52:44 +0000
Message-ID: <485151.patch.59462e258373@nixpkgs.nixlore.dev>
In-Reply-To: <485151@nixpkgs.nixlore.dev>
References: <485151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485151/commits/59462e258373365b189eeb6b870dfaa0ac50de6c
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-pre-push/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
index 6e12c8d9b188..2a7d58086192 100644
--- a/pkgs/by-name/jj/jj-pre-push/package.nix
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  fetchpatch2,
 }:
 
 python3Packages.buildPythonApplication rec {
