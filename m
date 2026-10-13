From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] nix-fallback-paths: 2.34.8 -> 2.34.9
Date: Tue, 13 Oct 2026 20:26:05 +0000
Message-ID: <573757.patch.8c172edc5434@nixpkgs.nixlore.dev>
In-Reply-To: <573757@nixpkgs.nixlore.dev>
References: <573757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573757/commits/8c172edc5434b872502ad3a0ee1dae0f5f67474d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl https://releases.nixos.org/nix/nix-2.34.9/fallback-paths.nix > nixos/modules/installer/tools/nix-fallback-paths.nix
---
 nixos/modules/installer/tools/nix-fallback-paths.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/installer/tools/nix-fallback-paths.nix b/nixos/modules/installer/tools/nix-fallback-paths.nix
index b9b8307c3ed1..a32500c387e9 100644
--- a/nixos/modules/installer/tools/nix-fallback-paths.nix
+++ b/nixos/modules/installer/tools/nix-fallback-paths.nix
@@ -1,8 +1,8 @@
 {
-  x86_64-linux = "/nix/store/09hmdfh1i61532nvhi1p1f37l9hjl6z7-nix-2.34.8";
-  i686-linux = "/nix/store/5f24f8nk8wnm6fimnx36cl1yhv0i3pli-nix-2.34.8";
-  aarch64-linux = "/nix/store/61m1ki4yy2b9gybx42p6czw8irmj7p5i-nix-2.34.8";
-  riscv64-linux = "/nix/store/gf1ja21cvli7zl978a8bm0ixl5k69kgg-nix-riscv64-unknown-linux-gnu-2.34.8";
-  x86_64-darwin = "/nix/store/kcnnz1r3sgp0bdpf3vjwqgqmk2m02rn8-nix-2.34.8";
-  aarch64-darwin = "/nix/store/bfh32jcac5an863033jknr92qg729wl0-nix-2.34.8";
+  x86_64-linux = "/nix/store/mw9ls4zxx884y7yq0a04ildfdjfy1vn2-nix-2.34.9";
+  i686-linux = "/nix/store/y9q903h9k6hdk5230hixhlqlx0wh0i6n-nix-2.34.9";
+  aarch64-linux = "/nix/store/5cdlr6bdwqmp9ivi0w6qvb630087c6rc-nix-2.34.9";
+  riscv64-linux = "/nix/store/4v6bq8gg3ihkicrz9pmngs4x6hz1c92j-nix-riscv64-unknown-linux-gnu-2.34.9";
+  x86_64-darwin = "/nix/store/lmasvik7mpjvbvrq9d0sn8nz4jsfrdg7-nix-2.34.9";
+  aarch64-darwin = "/nix/store/pn4s0w703yqnv2rygfr6m47hjh2ydkad-nix-2.34.9";
 }
