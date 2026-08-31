From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerlab: 0.78.2 -> 0.79.0
Date: Mon, 31 Aug 2026 08:01:03 +0000
Message-ID: <558286.patch.4ebf2032a747@nixpkgs.nixlore.dev>
In-Reply-To: <558286@nixpkgs.nixlore.dev>
References: <558286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558286/commits/4ebf2032a7476611a7c884b5ef9cd2bf31b9209d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerlab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/containerlab/package.nix b/pkgs/by-name/co/containerlab/package.nix
index 8a7d6f33b601..4750f1dce057 100644
--- a/pkgs/by-name/co/containerlab/package.nix
+++ b/pkgs/by-name/co/containerlab/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "containerlab";
-  version = "0.78.2";
+  version = "0.79.0";
 
   src = fetchFromGitHub {
     owner = "srl-labs";
     repo = "containerlab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dDIG3Hfx24H9AkzSFgwzPeNeoX89kO2RzW8iNyKyrC0=";
+    hash = "sha256-xDBh9G7SfPSCSbzoAqpzcZmLWDgQQFBxKBiNFqBZedI=";
   };
 
-  vendorHash = "sha256-kRBYjxirApj91hNBz3a+NyRm8SqRTVeQQCz+JFsKY0U=";
+  vendorHash = "sha256-Z5AA/CuxT/9ZDhfZ7JOh19gb9nzIFHRP89F6xr+bUa0=";
 
   nativeBuildInputs = [
     installShellFiles
