From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/radicle: update seed nid
Date: Wed, 05 Nov 2025 14:45:26 +0000
Message-ID: <458840.patch.5ce2183606dd@nixpkgs.nixlore.dev>
In-Reply-To: <458840@nixpkgs.nixlore.dev>
References: <458840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458840/commits/5ce2183606dd25e7d021327af93c3dfde6bea0cf
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radicle.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
index 0c7c93359dae..21fc208d8255 100644
--- a/nixos/tests/radicle.nix
+++ b/nixos/tests/radicle.nix
@@ -6,7 +6,7 @@
 
 let
   # The Node ID depends on nodes.seed.services.radicle.privateKeyFile
-  seed-nid = "z6Mkg52RcwDrPKRzzHaYgBkHH3Gi5p4694fvPstVE9HTyMB6";
+  seed-nid = "z6MkhwX7wBkHQvcLazu2KDFK6UifGkLcoxNm2iA38fPH9LwU";
   seed-ssh-keys = import ./ssh-keys.nix pkgs;
   seed-tls-certs = import common/acme/server/snakeoil-certs.nix;
 
