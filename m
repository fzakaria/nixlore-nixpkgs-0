From: "Cees de Groot" <cg@cdegroot.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/li/libvirt/package.nix
Date: Mon, 06 Oct 2025 14:09:02 +0000
Message-ID: <449150.patch.15a863216ef1@nixpkgs.nixlore.dev>
In-Reply-To: <449150@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150/commits/15a863216ef18402478c8b63fe61fea02d659619
X-GitHub-Login: cdegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Adam C. Stephens <2071575+adamcstephens@users.noreply.github.com>
---
 pkgs/by-name/li/libvirt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index b16ac1c2dd23..dc3db9a1b4ed 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -108,7 +108,7 @@ let
       zfs
     ]
     ++ lib.optionals enableLvm2 [
-      zfs
+      lvm2
     ]
   );
 in
