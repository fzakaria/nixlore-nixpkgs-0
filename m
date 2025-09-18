From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vagrant: 2.4.8 -> 2.4.9 Necessary for VirtualBox 7.2 compatibility.
Date: Thu, 18 Sep 2025 20:23:40 +0000
Message-ID: <444115.patch.d186f38598cd@nixpkgs.nixlore.dev>
In-Reply-To: <444115@nixpkgs.nixlore.dev>
References: <444115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444115/commits/d186f38598cd28e8a4cf0bb4fbf138bba4ee455d
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves NixOS#443778
---
 pkgs/by-name/va/vagrant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vagrant/package.nix b/pkgs/by-name/va/vagrant/package.nix
index 5b8ef95f743c..34f66e1028af 100644
--- a/pkgs/by-name/va/vagrant/package.nix
+++ b/pkgs/by-name/va/vagrant/package.nix
@@ -16,9 +16,9 @@
 let
   # NOTE: bumping the version and updating the hash is insufficient;
   # you must use bundix to generate a new gemset.nix in the Vagrant source.
-  version = "2.4.8";
+  version = "2.4.9";
   url = "https://github.com/hashicorp/vagrant/archive/v${version}.tar.gz";
-  hash = "sha256-AVagvZKbVT4RWrCJdskhABTunRM9tBb5+jovYM/VF+0=";
+  hash = "sha256-xlL0YLY5yG9Q2L93Ag1pO/F8LOp+JdcgrvWyw+bZP/I";
 
   ruby = ruby_3_4;
 
