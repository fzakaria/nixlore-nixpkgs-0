From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etcd: update to 3.7
Date: Mon, 01 Jun 2026 22:59:46 +0000
Message-ID: <526917.patch.b278516a50bd@nixpkgs.nixlore.dev>
In-Reply-To: <526917@nixpkgs.nixlore.dev>
References: <526917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526917/commits/b278516a50bdb8f775918f24765077e171ca0c56
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 pkgs/by-name/et/etcd/package.nix     | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 7e77b0f16e06..3c6902aa68b0 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -223,6 +223,8 @@
 
 - `podgrab` package was dropped, as it is unmaintained.
 
+- `etcd` has been updated from `3.6.x` to `3.7.x`. Please ensure that you follow upstream's [migration notes](https://etcd.io/docs/v3.7/upgrades/upgrade_3_7/).
+
 - `rke2` retires ingress-nginx and transitions to Traefik starting in `rke2_1_36`. Because ingress-nginx was retired upstream as of March 2026, Traefik is now the default
   for new clusters starting in v1.36 (existing clusters will keep their current ingress upon upgrade to avoid breakage). This transition brings the following structural changes:
   - Airgapped Environments: The rke2-images-core tarball now contains Traefik images instead of ingress-nginx. The standalone rke2-images-traefik tarball has been removed.
diff --git a/pkgs/by-name/et/etcd/package.nix b/pkgs/by-name/et/etcd/package.nix
index 895d961b7642..56968be4055b 100644
--- a/pkgs/by-name/et/etcd/package.nix
+++ b/pkgs/by-name/et/etcd/package.nix
@@ -1,3 +1,3 @@
-{ etcd_3_6 }:
+{ etcd_3_7 }:
 
-etcd_3_6
+etcd_3_7
