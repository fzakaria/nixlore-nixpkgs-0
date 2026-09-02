From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] topkg: remove unused argument
Date: Wed, 02 Sep 2026 05:18:19 +0000
Message-ID: <559002.patch.4f7e1342af5b@nixpkgs.nixlore.dev>
In-Reply-To: <559002@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002/commits/4f7e1342af5b2fcccb14a02291ac9a28c68679ed
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/topkg.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/ocaml/topkg.nix b/pkgs/build-support/ocaml/topkg.nix
index 3648b19faad3..779b45fb4f33 100644
--- a/pkgs/build-support/ocaml/topkg.nix
+++ b/pkgs/build-support/ocaml/topkg.nix
@@ -7,7 +7,6 @@
   topkg,
   ocamlbuild,
   cmdliner,
-  odoc,
   b0,
 }:
 
