From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ocamlPackages.async_rpc_websocket: fix build on darwin
Date: Sat, 08 Aug 2026 20:31:58 +0000
Message-ID: <550596.patch.a6ea38cbc8e4@nixpkgs.nixlore.dev>
In-Reply-To: <550596@nixpkgs.nixlore.dev>
References: <550596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550596/commits/a6ea38cbc8e48a9567e95ba2dfe7c0fbd10b3000
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index daf76526e0b6..e37d9c284622 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -177,6 +177,7 @@ with self;
       async_websocket
       cohttp_async_websocket
     ];
+    __darwinAllowLocalNetworking = true;
   };
 
   async_sendfile = janePackage {
