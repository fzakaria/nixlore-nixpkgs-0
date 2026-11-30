From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/immich: update vectorchord's cargo-pgrx override
Date: Mon, 30 Nov 2026 19:31:13 +0000
Message-ID: <595749.patch.8c7696867187@nixpkgs.nixlore.dev>
In-Reply-To: <595749@nixpkgs.nixlore.dev>
References: <595749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595749/commits/8c76968671874daec1f277ca8a52b0f6ac0a9be7
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by https://github.com/NixOS/nixpkgs/pull/591118
---
 nixos/tests/web-apps/immich-vectorchord-reindex.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/immich-vectorchord-reindex.nix b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
index da808cf64a8e..c709b873fbcb 100644
--- a/nixos/tests/web-apps/immich-vectorchord-reindex.nix
+++ b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
@@ -25,7 +25,7 @@
           # See version number at https://github.com/tensorchord/VectorChord/blob/1.1.0/crates/vchordrq/src/tuples.rs#L23
           vectorchord =
             (ps.vectorchord.override {
-              cargo-pgrx_0_17_0 = pkgs.cargo-pgrx_0_16_0;
+              cargo-pgrx_0_19_4 = pkgs.cargo-pgrx_0_16_0;
             }).overrideAttrs
               (
                 finalAttrs: _: {
