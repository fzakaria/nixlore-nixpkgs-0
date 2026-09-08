From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/image/repart-image: fix Format=empty
Date: Tue, 08 Sep 2026 22:52:58 +0000
Message-ID: <561452.patch.0dc68a4c775a@nixpkgs.nixlore.dev>
In-Reply-To: <561452@nixpkgs.nixlore.dev>
References: <561452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561452/commits/0dc68a4c775abcc52fc347986a585106fc644297
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e72abfc4a0d77661f668efbaf1493f21617982fb)
---
 nixos/modules/image/repart-image.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
index 9b4447b18816..35caf88484ca 100644
--- a/nixos/modules/image/repart-image.nix
+++ b/nixos/modules/image/repart-image.nix
@@ -110,6 +110,7 @@ let
     "btrfs" = [ btrfs-progs ];
     "xfs" = [ xfsprogs ];
     "swap" = [ util-linux ];
+    "empty" = [ ];
   };
 
   fileSystemTools = builtins.concatMap (f: fileSystemToolMapping."${f}") fileSystems;
