From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vagrant: Set dontCheckForBrokenSymlinks
Date: Sun, 20 Jul 2025 16:45:24 +0000
Message-ID: <426971.patch.4f27444a44b9@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971/commits/4f27444a44b942fb5bb18a3d15b071364ae94afe
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/va/vagrant/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/va/vagrant/package.nix b/pkgs/by-name/va/vagrant/package.nix
index fb52d3ebc0c9..7459bb1f2bbe 100644
--- a/pkgs/by-name/va/vagrant/package.nix
+++ b/pkgs/by-name/va/vagrant/package.nix
@@ -36,6 +36,7 @@ let
             inherit url hash;
           };
           inherit version;
+          dontCheckForBrokenSymlinks = true;
         };
       }
       // lib.optionalAttrs withLibvirt (import ./gemset_libvirt.nix)
