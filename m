From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] freebsd.libcam: fix build
Date: Fri, 06 Mar 2026 20:16:10 +0000
Message-ID: <497339.patch.6f37b27b3b47@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/6f37b27b3b4754f8b40e86a861dbc1cb48c737af
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix
index 90341417d67f..cdd42a5cb299 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix
@@ -7,6 +7,7 @@ mkDerivation {
   path = "lib/libcam";
   extraPaths = [
     "sys/cam"
+    "sys/dev/nvme"
   ];
   buildInputs = [
     libsbuf
