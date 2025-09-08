From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/silverbullet: remove extraArgs
Date: Mon, 08 Sep 2025 20:36:02 +0000
Message-ID: <441299.patch.c57a589ae772@nixpkgs.nixlore.dev>
In-Reply-To: <441299@nixpkgs.nixlore.dev>
References: <441299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441299/commits/c57a589ae77219c7e4cb77922703af547f3b9918
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As neither seems to be supported in current release
---
 nixos/tests/silverbullet.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/silverbullet.nix b/nixos/tests/silverbullet.nix
index af2c6d5ec2a7..8a4baedd0a1a 100644
--- a/nixos/tests/silverbullet.nix
+++ b/nixos/tests/silverbullet.nix
@@ -27,10 +27,6 @@
           SB_USER=user:password
           SB_AUTH_TOKEN=test
         '';
-        extraArgs = [
-          "--reindex"
-          "--db /home/test/silverbullet/custom.db"
-        ];
       };
     };
 
