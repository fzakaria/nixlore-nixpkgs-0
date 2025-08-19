From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.19.1 -> 3.20.1
Date: Tue, 19 Aug 2025 12:41:18 +0000
Message-ID: <434948.c3200600505@nixpkgs.nixlore.dev>
In-Reply-To: <434948@nixpkgs.nixlore.dev>
References: <434948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434948#issuecomment-3200600505
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
diff --git a/pkgs/development/ocaml-modules/dune-rpc/default.nix b/pkgs/development/ocaml-modules/dune-rpc/default.nix
index 2814f4e8f5da..85d7e1611b9e 100644
--- a/pkgs/development/ocaml-modules/dune-rpc/default.nix
+++ b/pkgs/development/ocaml-modules/dune-rpc/default.nix
@@ -4,8 +4,8 @@
   dune_3,
   csexp,
   stdune,
+  ocamlc-loc,
   ordering,
-  pp,
   xdg,
   dyn,
 }:
@@ -14,15 +14,13 @@ buildDunePackage {
   pname = "dune-rpc";
   inherit (dune_3) src version;

-  duneVersion = "3";
-
   dontAddPrefix = true;

   propagatedBuildInputs = [
     csexp
     stdune
+    ocamlc-loc
     ordering
-    pp
     xdg
     dyn
   ];
~~~
