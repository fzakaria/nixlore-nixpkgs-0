From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opa-envoy-plugin: 1.22.4-envoy -> 1.23.0-envoy-1
Date: Wed, 02 Dec 2026 17:05:44 +0000
Message-ID: <596710.patch.fcfdc17c8288@nixpkgs.nixlore.dev>
In-Reply-To: <596710@nixpkgs.nixlore.dev>
References: <596710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596710/commits/fcfdc17c8288043ef4f32d197e02681016e6cece
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opa-envoy-plugin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
index 9f17d7083f71..a4479ef76615 100644
--- a/pkgs/by-name/op/opa-envoy-plugin/package.nix
+++ b/pkgs/by-name/op/opa-envoy-plugin/package.nix
@@ -14,16 +14,16 @@ assert
 
 buildGoModule (finalAttrs: {
   pname = "opa-envoy-plugin";
-  version = "1.22.4-envoy";
+  version = "1.23.0-envoy-1";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa-envoy-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xEug4/g+onR5vAsANZTTV7C4zPbazBrQsEE2JYJExBM=";
+    hash = "sha256-UYMCt94cmLjIbElzUdh8jz0Ule29cv3D8CVmyCxfdak=";
   };
 
-  vendorHash = "sha256-3T3Fp99Iqogl/IFUTo4hyE+DeU95/2H447tg4VxdMTs=";
+  vendorHash = "sha256-ZX5Ur7af7jTU1X3KzDqt4JlpPesF6eF/XsPOzcLRIYM=";
 
   nativeBuildInputs = [ installShellFiles ];
 
