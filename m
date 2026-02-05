From: "Ilosariph" <71074737+Ilosariph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny-dfr: 0.3.6 -> 0.3.5-unstable-2025-08-11
Date: Thu, 05 Feb 2026 19:49:30 +0000
Message-ID: <487402.patch.fe2bb056fbaf@nixpkgs.nixlore.dev>
In-Reply-To: <487402@nixpkgs.nixlore.dev>
References: <487402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487402/commits/fe2bb056fbaf05bf1d3640a53d6ca5ace51659ac
X-GitHub-Login: Ilosariph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-dfr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
index 0d5c65ef41e1..e2877c582c43 100644
--- a/pkgs/by-name/ti/tiny-dfr/package.nix
+++ b/pkgs/by-name/ti/tiny-dfr/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tiny-dfr";
-  version = "0.3.5";
+  version = "0.3.5-unstable-2025-08-11";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "tiny-dfr";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-G4OeYZH3VF6fKWxHYLTmwzQmQ4JupgYNH/6aJSgINvg=";
+    rev = "a04f1abf4179d0e3c2ddf5c9b1a442b923680ef9";
+    hash = "sha256-dUqF1ct/ioR5+cA06S8BIA8yc3FksLC0vj+FQEUfpXI=";
   };
 
-  cargoHash = "sha256-/PtoAc2ZNJfW5gegcFQAAlEmjSMysZ+QebVfHtW35Nk=";
+  cargoHash = "sha256-ObE4aYHfCeQdamhSZmZbgNSHawRyUl5xFWdIhor16pI=";
 
   nativeBuildInputs = [
     pkg-config
