From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.janeStreet.patdiff: fix build
Date: Sun, 01 Nov 2026 23:30:30 +0000
Message-ID: <581999.patch.85c3dab3f91d@nixpkgs.nixlore.dev>
In-Reply-To: <581999@nixpkgs.nixlore.dev>
References: <581999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581999/commits/85c3dab3f91ddfc355d4e24f7e6770ebbafd4f3c
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patdiff` no longer depends on pcre since 0.17.

Related: https://github.com/janestreet/patdiff/blob/db7c0c244f9c7e88aa6d91ecf68201ab1c1889b0/CHANGES.md?plain=1#L27
---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index e37d9c284622..7923d66f1f49 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -1028,7 +1028,6 @@ with self;
     propagatedBuildInputs = [
       core_unix
       patience_diff
-      ocaml_pcre
     ];
     meta = {
       description = "File Diff using the Patience Diff algorithm";
