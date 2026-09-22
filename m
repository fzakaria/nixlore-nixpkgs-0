From: "Colton J. McCurdy" <mccurdyc22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitrs: bumped to v0.4.1
Date: Tue, 22 Sep 2026 16:25:22 +0000
Message-ID: <565915.patch.2042c1c1123d@nixpkgs.nixlore.dev>
In-Reply-To: <565915@nixpkgs.nixlore.dev>
References: <565915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565915/commits/2042c1c1123d043da273b502748050b6b3173315
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Colton J. McCurdy <mccurdyc22@gmail.com>
---
 pkgs/by-name/gi/gitrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitrs/package.nix b/pkgs/by-name/gi/gitrs/package.nix
index 20126a27fd01..356744ae8b69 100644
--- a/pkgs/by-name/gi/gitrs/package.nix
+++ b/pkgs/by-name/gi/gitrs/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitrs";
-  version = "v0.3.6";
+  version = "v0.4.1";
 
   src = fetchFromGitHub {
     owner = "mccurdyc";
     repo = "gitrs";
     rev = finalAttrs.version;
-    hash = "sha256-+43XJroPNWmdUC6FDL84rZWrJm5fzuUXfpDkAMyVQQg=";
+    hash = "sha256-YxojhqcP5Jj+GUhZxwyz1WXpRrTc4mZKxJbJdbnEZ48=";
   };
 
-  cargoHash = "sha256-uDDk1wztXdINPSVF6MvDy+lHIClMLp13HZSTpIgLypM=";
+  cargoHash = "sha256-uxK7HSP7rTPsnSwgj8pJRdXR2N9xqx21TycTRCjdAGo=";
 
   nativeBuildInputs = [
     pkg-config # for openssl
