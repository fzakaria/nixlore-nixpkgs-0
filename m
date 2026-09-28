From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.capnp-rpc: add akirak as a maintainer
Date: Mon, 28 Sep 2026 08:52:45 +0000
Message-ID: <567784.patch.41dce2482427@nixpkgs.nixlore.dev>
In-Reply-To: <567784@nixpkgs.nixlore.dev>
References: <567784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567784/commits/41dce24824279dc5a6701bfc3dd926e7f985c19d
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/capnp-rpc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/capnp-rpc/default.nix b/pkgs/development/ocaml-modules/capnp-rpc/default.nix
index 88a8653ce46a..025a7e8bd237 100644
--- a/pkgs/development/ocaml-modules/capnp-rpc/default.nix
+++ b/pkgs/development/ocaml-modules/capnp-rpc/default.nix
@@ -52,5 +52,8 @@ buildDunePackage (finalAttrs: {
     homepage = "https://github.com/mirage/capnp-rpc";
     changelog = "https://github.com/mirage/capnp-rpc/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      akirak
+    ];
   };
 })
