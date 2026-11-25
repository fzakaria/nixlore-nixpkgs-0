From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unftp: 0.16.0 -> 0.17.0
Date: Wed, 25 Nov 2026 10:47:54 +0000
Message-ID: <592980.patch.d9827db96690@nixpkgs.nixlore.dev>
In-Reply-To: <592980@nixpkgs.nixlore.dev>
References: <592980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592980/commits/d9827db96690dddd1e0ec61b4fc595627b6575aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unftp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unftp/package.nix b/pkgs/by-name/un/unftp/package.nix
index 1e4d58b24747..e1c705b7f64a 100644
--- a/pkgs/by-name/un/unftp/package.nix
+++ b/pkgs/by-name/un/unftp/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "unftp";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "Cloudinvoke";
     repo = "unftp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z9Cse4/QO7uH46foL7lagtffZGhfZ24rS/yP3A9s9zU=";
+    hash = "sha256-rlgpHPhBrHQW4fo+QLxG/0Z50KSHQmYAEGpCcqJ1mGk=";
   };
 
-  cargoHash = "sha256-fR03iwfd5QZ3iU4jxYcQbVcgR+s+dUIRIIgHDt+n8EA=";
+  cargoHash = "sha256-54vz348nuyufocDIh+HlkYTub1Wq0ICF+iE1+YnULCI=";
 
   nativeBuildInputs = [ pkg-config ];
 
