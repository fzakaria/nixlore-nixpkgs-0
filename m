From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opa-envoy-plugin: 1.22.2-envoy -> 1.22.4-envoy
Date: Sun, 22 Nov 2026 21:39:36 +0000
Message-ID: <591865.patch.69fceb7778be@nixpkgs.nixlore.dev>
In-Reply-To: <591865@nixpkgs.nixlore.dev>
References: <591865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591865/commits/69fceb7778be44c820631da6192c836118e0b92d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opa-envoy-plugin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
index afdf4125e809..9f17d7083f71 100644
--- a/pkgs/by-name/op/opa-envoy-plugin/package.nix
+++ b/pkgs/by-name/op/opa-envoy-plugin/package.nix
@@ -14,16 +14,16 @@ assert
 
 buildGoModule (finalAttrs: {
   pname = "opa-envoy-plugin";
-  version = "1.22.2-envoy";
+  version = "1.22.4-envoy";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa-envoy-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c5w09h3XCOmOWZVDHU9SCTaF9Dpvn2tSiTiY/JSVmlE=";
+    hash = "sha256-xEug4/g+onR5vAsANZTTV7C4zPbazBrQsEE2JYJExBM=";
   };
 
-  vendorHash = "sha256-VYNjNhax04VVAiBqtb0Nsk64Pic9HZ31VZv7Z7lhO50=";
+  vendorHash = "sha256-3T3Fp99Iqogl/IFUTo4hyE+DeU95/2H447tg4VxdMTs=";
 
   nativeBuildInputs = [ installShellFiles ];
 
