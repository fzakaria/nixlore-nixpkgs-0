From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] freebsd.lib80211: install configuration files
Date: Fri, 06 Mar 2026 20:16:14 +0000
Message-ID: <497339.patch.356fcd58bace@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/356fcd58bace7f34116a9fe7ddf67c717c5d4a01
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/lib80211.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/lib80211.nix b/pkgs/os-specific/bsd/freebsd/pkgs/lib80211.nix
index 1cc8d337e057..c2f15c851f12 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/lib80211.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/lib80211.nix
@@ -10,4 +10,9 @@ mkDerivation {
     libbsdxml
   ];
   clangFixup = true;
+
+  installTargets = [
+    "install"
+    "installconfig"
+  ];
 }
