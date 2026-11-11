From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npb: 1.2.1 -> 1.2.2
Date: Wed, 11 Nov 2026 13:41:16 +0000
Message-ID: <586725.patch.d68748ba3ec0@nixpkgs.nixlore.dev>
In-Reply-To: <586725@nixpkgs.nixlore.dev>
References: <586725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586725/commits/d68748ba3ec0c2eab8210933c283b4428ebc9577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
index 2e621358ea4d..c215f581c83b 100644
--- a/pkgs/by-name/np/npb/package.nix
+++ b/pkgs/by-name/np/npb/package.nix
@@ -27,7 +27,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npb";
-  version = "1.2.1";
+  version = "1.2.2";
 
   __structuredAttrs = true;
 
@@ -35,10 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "samestep";
     repo = "npb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Cnorizn6rAgNPY5QrPhfplAwcNU0LZbUhq+dCQj/PI=";
+    hash = "sha256-jGpuGREsth+sI+9EWCcItV9tVTLIFsnhCo89Jj7wdyk=";
   };
 
-  cargoHash = "sha256-AQ3EqL3NyikwW5ck8xhI7UV3arOZUEjmXFmkkT6WUGA=";
+  cargoHash = "sha256-ychFjWdbkDiFmYYpv9JTK1k25H2AcBizDkka/LDEmqM=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optional buildCanExecuteHost installShellFiles;
 
