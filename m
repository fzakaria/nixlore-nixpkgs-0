From: "Glen Huang" <me@glenhuang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iso-image: add jq to PATH
Date: Thu, 31 Jul 2025 06:24:52 +0000
Message-ID: <429759.patch.80afe79aceb9@nixpkgs.nixlore.dev>
In-Reply-To: <429759@nixpkgs.nixlore.dev>
References: <429759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429759/commits/80afe79aceb96107432cc5524bb9e84f144a3e7a
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's previously already in the clousure, and is actually needed by disko without deps.
---
 nixos/modules/profiles/base.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index ba05c31393c0..fffc53c8e551 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -45,6 +45,9 @@
     # Some compression/archiver tools.
     pkgs.unzip
     pkgs.zip
+
+    # Some utilities
+    pkgs.jq
   ];
 
   # Include support for various filesystems and tools to create / manipulate them.
