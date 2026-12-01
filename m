From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sheldon: 0.8.5 -> 0.8.6
Date: Tue, 01 Dec 2026 14:47:16 +0000
Message-ID: <596131.patch.6e21a726898e@nixpkgs.nixlore.dev>
In-Reply-To: <596131@nixpkgs.nixlore.dev>
References: <596131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596131/commits/6e21a726898e722d0374fc21efd7758200f4f8c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sheldon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/sheldon/package.nix b/pkgs/by-name/sh/sheldon/package.nix
index 845aa0535056..31edd1de40a9 100644
--- a/pkgs/by-name/sh/sheldon/package.nix
+++ b/pkgs/by-name/sh/sheldon/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sheldon";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "rossmacarthur";
     repo = "sheldon";
     rev = finalAttrs.version;
-    hash = "sha256-zVwqVYaUY8LJhWENDiD89p/CzvsEVkpaPnYVyCJUf3s=";
+    hash = "sha256-abyyoUILE3HZE2236CHNXPzkrtHbgSNHSqENFiNslRY=";
   };
 
-  cargoHash = "sha256-4TDDNqlcs7LTmL9uHBjE8SHft38juUJUj8sLCimnTyc=";
+  cargoHash = "sha256-UyFKTLyHfIM0q20PD3QnDqu5pjL9/fqAcMH7lUaLbsQ=";
 
   buildInputs = [
     openssl
