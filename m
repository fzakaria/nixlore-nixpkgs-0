From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherlock: 0.16.0-unstable-2026-05-09 -> 0.16.0
Date: Sun, 14 Jun 2026 12:33:47 +0000
Message-ID: <531641.patch.da08d7b3eaf8@nixpkgs.nixlore.dev>
In-Reply-To: <531641@nixpkgs.nixlore.dev>
References: <531641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531641/commits/da08d7b3eaf8158174b2c57d0bf416035b647653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sherlock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
index b8a8afc5c921..3592fb71a0cf 100644
--- a/pkgs/by-name/sh/sherlock/package.nix
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sherlock";
-  version = "0.16.0-unstable-2026-05-09";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
