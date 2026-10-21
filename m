From: "kawayww" <kawayww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tola: 0.8.0 -> 0.8.1
Date: Wed, 21 Oct 2026 06:59:00 +0000
Message-ID: <576712.patch.b6d59d49967e@nixpkgs.nixlore.dev>
In-Reply-To: <576712@nixpkgs.nixlore.dev>
References: <576712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576712/commits/b6d59d49967e1e83ec4ec018b55f8e7ddc365259
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tola/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
index afb64af73b24..259c8e5a9e1a 100644
--- a/pkgs/by-name/to/tola/package.nix
+++ b/pkgs/by-name/to/tola/package.nix
@@ -11,13 +11,13 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "tola";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "tola-rs";
     repo = "tola-ssg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nFM+EXi3njnyfUxEGYPvk4izmmVs4ZW2ebOEGCwey+I=";
+    hash = "sha256-+3KXgmGsMMtzF75hslACj+Ko/FV0TcquYNeAEolhzRQ=";
   };
 
   nativeBuildInputs = [
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  cargoHash = "sha256-0cpAm4QHvgH0VlZm65/5pmD82nTBl23kHkNouiyXFyE=";
+  cargoHash = "sha256-WxuWDHeX0qobwMz8Ttypls1qQiqUewOfkLwp01CFVXg=";
 
   # Tests bind localhost TCP listeners on macOS.
   __darwinAllowLocalNetworking = true;
