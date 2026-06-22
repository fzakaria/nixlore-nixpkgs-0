From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trajan: 1.0.1 -> 1.0.2
Date: Mon, 22 Jun 2026 04:39:26 +0000
Message-ID: <534130.patch.b781477a7be6@nixpkgs.nixlore.dev>
In-Reply-To: <534130@nixpkgs.nixlore.dev>
References: <534130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534130/commits/b781477a7be6563eba3fdd7a4d1e73f4b9859708
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trajan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trajan/package.nix b/pkgs/by-name/tr/trajan/package.nix
index 698e959f0866..4edf722555f8 100644
--- a/pkgs/by-name/tr/trajan/package.nix
+++ b/pkgs/by-name/tr/trajan/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trajan";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "trajan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1YtwO4xT1KO1wZjeMEMpxbMsUXFgaprnAmhXqqFV9Xs=";
+    hash = "sha256-qLGu3Q509rC0flwXogruN2SzoRPbDsHia7nDaZr3ck4=";
   };
 
-  vendorHash = "sha256-xJdfYpVjpkyKlSPeQZ6SlNuq4ckyLw0kA66LXweS1dU=";
+  vendorHash = "sha256-hfOd2Us4vyEA7P4mDHCn1zsJr2o5Kxw2MG/B0zvivHs=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
