From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roxctl: 5.0.0 -> 5.0.1
Date: Mon, 07 Dec 2026 14:41:01 +0000
Message-ID: <598786.patch.a29c22d5bba3@nixpkgs.nixlore.dev>
In-Reply-To: <598786@nixpkgs.nixlore.dev>
References: <598786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598786/commits/a29c22d5bba32c4ad0d2eb85933f879a561657b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roxctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roxctl/package.nix b/pkgs/by-name/ro/roxctl/package.nix
index 4ec416252286..18de7e9ab5f5 100644
--- a/pkgs/by-name/ro/roxctl/package.nix
+++ b/pkgs/by-name/ro/roxctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "roxctl";
-  version = "5.0.0";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "stackrox";
     repo = "stackrox";
     rev = finalAttrs.version;
-    sha256 = "sha256-rE0VSb0Lup1/rNtX9IGeMMUmIusq/09CtbYXRljZPHA=";
+    sha256 = "sha256-1gbXxImDeGbfNVKTmWLmzQ6ooDeU4MDpiJMlUCaw9Ls=";
   };
 
-  vendorHash = "sha256-FrWS34jFV8NFvcWga6o8wA3US+e6TQKxSio5pp7H21E=";
+  vendorHash = "sha256-I1CuRYTojqe6zBcfy1JyXVHBTJ+sK4Nt/93s13Z2VWw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
