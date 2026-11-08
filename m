From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otpauth: 0.6.1 -> 0.7.0
Date: Sun, 08 Nov 2026 19:26:54 +0000
Message-ID: <585067.patch.078fc84f3cf8@nixpkgs.nixlore.dev>
In-Reply-To: <585067@nixpkgs.nixlore.dev>
References: <585067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585067/commits/078fc84f3cf8f01dad613c42fe79be111aa8ce87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otpauth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/otpauth/package.nix b/pkgs/by-name/ot/otpauth/package.nix
index 7a88f8d86a70..04af25b23c32 100644
--- a/pkgs/by-name/ot/otpauth/package.nix
+++ b/pkgs/by-name/ot/otpauth/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "otpauth";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "dim13";
     repo = "otpauth";
     rev = "v${version}";
-    sha256 = "sha256-9N13rXnUFimOTBEw2yDhbp2rUDt850SkVvVoOphhxbc=";
+    sha256 = "sha256-h1aIb+PbKPPJsKM7OGVPO8epEfFdiX7IlqGIrPieS7Q=";
   };
 
   vendorHash = "sha256-FZ5nWw9BYzQKWTDX1jRreaOaMkhWf/VeQx9vHdGYuKc=";
