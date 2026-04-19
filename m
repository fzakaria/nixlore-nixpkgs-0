From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcu: Drop OPNA2608 from meta.maintainers
Date: Sun, 19 Apr 2026 10:52:25 +0000
Message-ID: <511360.patch.bf9fbbc7154d@nixpkgs.nixlore.dev>
In-Reply-To: <511360@nixpkgs.nixlore.dev>
References: <511360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511360/commits/bf9fbbc7154dc080245a54756a281b639940a703
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My support period expired, so I can't continue updating & maintaining new versions of this software.
---
 pkgs/by-name/rc/rcu/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 7ada33d6bec9..701f9c6c7129 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -187,7 +187,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "http://www.davisr.me/projects/rcu/";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
-      OPNA2608
       m0streng0
     ];
     hydraPlatforms = [ ]; # requireFile used as src
