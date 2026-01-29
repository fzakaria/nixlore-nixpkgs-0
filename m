From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: 8.25.1 -> 8.26.0
Date: Thu, 29 Jan 2026 05:13:57 +0000
Message-ID: <484969.patch.449ba19d1e84@nixpkgs.nixlore.dev>
In-Reply-To: <484969@nixpkgs.nixlore.dev>
References: <484969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484969/commits/449ba19d1e8468e64ce770eefffffd5f7e3e4b0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotenberg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index ea1afb5c0fd9..75956c782e62 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -24,7 +24,7 @@ let
 in
 buildGo125Module rec {
   pname = "gotenberg";
-  version = "8.25.1";
+  version = "8.26.0";
 
   outputs = [
     "out"
@@ -35,10 +35,10 @@ buildGo125Module rec {
     owner = "gotenberg";
     repo = "gotenberg";
     tag = "v${version}";
-    hash = "sha256-qQuK7ylwKeBI+ijScFB2jTd0nmb+tGuk09AOFroDIG0=";
+    hash = "sha256-lOMUiA9Rcv0ks3qaYPoMjSX/FECjVueURWQcTuQkdAQ=";
   };
 
-  vendorHash = "sha256-uQDRo5TbT+9s0YZxcUqOESHU9hTvXAMrIiaz/6ZZEAY=";
+  vendorHash = "sha256-CKH/bUyZvefODjBM7dhkzOPuor7fzyBmUO07P+KnQuQ=";
 
   postPatch = ''
     find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${src}#g' {} \;
