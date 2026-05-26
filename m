From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owners: Add @tfc to nixos test driver modules folder
Date: Tue, 26 May 2026 08:53:41 +0000
Message-ID: <524366.patch.22253f78ec49@nixpkgs.nixlore.dev>
In-Reply-To: <524366@nixpkgs.nixlore.dev>
References: <524366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524366/commits/22253f78ec4908049a6a63197be5b3bd3692f3de
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 66055144f662..343b4283340f 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -124,6 +124,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 
 # NixOS integration test driver
 /nixos/lib/test-driver  @tfc
+/nixos/lib/testing      @tfc
 
 # NixOS QEMU virtualisation
 /nixos/modules/virtualisation/qemu-vm.nix                 @raitobezarius
