From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/incus/virtual-machine: use repart image
Date: Sun, 06 Sep 2026 16:47:55 +0000
Message-ID: <560600.patch.cda9ddd8de51@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600/commits/cda9ddd8de51ac7b6249fa56e1d8ae3486789f57
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index f29e20efe19c..58cf13a85da9 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -437,7 +437,7 @@ rec {
               versionModule
               ./maintainers/scripts/incus/incus-virtual-machine-image.nix
             ];
-          }).config.system.build.qemuImage
+          }).config.system.build.repartImage
         )
       );
 
