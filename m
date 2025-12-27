From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] .github/labeler.yml: update xfce paths
Date: Sat, 27 Dec 2025 02:31:51 +0000
Message-ID: <474484.patch.2e7019cb5ba6@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/2e7019cb5ba6748f8995c817b8936212dba66e5b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Core packages and most panel plugins and thunar plugins.
Some of the apps are not covered but I don't plan to make the list
too long for now.
---
 .github/labeler.yml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 9cdc7dcd7e7b..8ddf598bc52b 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -589,6 +589,15 @@
               - nixos/modules/services/x11/desktop-managers/xfce.nix
               - nixos/tests/xfce.nix
               - pkgs/desktops/xfce/**/*
+              - pkgs/by-name/ga/garcon/**/*
+              - pkgs/by-name/li/libxfce4*/**/*
+              - pkgs/by-name/th/thunar/**/*
+              - pkgs/by-name/th/thunar-*/**/*
+              - pkgs/by-name/tu/tumbler/**/*
+              - pkgs/by-name/xf/xfce4-*/**/*
+              - pkgs/by-name/xf/xfconf/**/*
+              - pkgs/by-name/xf/xfdesktop/**/*
+              - pkgs/by-name/xf/xfwm4/**/*
 
 "6.topic: zig":
   - any:
