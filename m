From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubeseal: 0.40.0 -> 0.41.2
Date: Mon, 16 Nov 2026 14:13:27 +0000
Message-ID: <589043.patch.a9ab21abf7da@nixpkgs.nixlore.dev>
In-Reply-To: <589043@nixpkgs.nixlore.dev>
References: <589043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589043/commits/a9ab21abf7daceff6c392240b28261ee1203300f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubeseal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubeseal/package.nix b/pkgs/by-name/ku/kubeseal/package.nix
index 0a88f231fb06..5677e4cf59a3 100644
--- a/pkgs/by-name/ku/kubeseal/package.nix
+++ b/pkgs/by-name/ku/kubeseal/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubeseal";
-  version = "0.40.0";
+  version = "0.41.2";
 
   src = fetchFromGitHub {
     owner = "bitnami";
     repo = "sealed-secrets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lhN9rIi6C3+fVnh2cv11sVYG5uxpJAIWOemyde8Xkb4=";
+    hash = "sha256-tGxYrvtxcVeL5wk+j0RJ+B3CQchSmgXNs1pQGK2YAwY=";
   };
 
-  vendorHash = "sha256-6+SKSChuU+JZzCcPVeiQ6VhF/bCVwv2Uo4+7+h8aZVs=";
+  vendorHash = "sha256-Huyp1EVmxuhbRruhuG3trw1mJiCvKss+s428VKLm/B8=";
 
   subPackages = [ "cmd/kubeseal" ];
 
