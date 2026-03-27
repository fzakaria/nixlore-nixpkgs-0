From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sirit: fix hash
Date: Fri, 27 Mar 2026 09:45:47 +0000
Message-ID: <504003.patch.8353dbb421c7@nixpkgs.nixlore.dev>
In-Reply-To: <504003@nixpkgs.nixlore.dev>
References: <504003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504003/commits/8353dbb421c78dc75cbba6b315971f4ed1f24671
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tag was force pushed upstream, diff only touches CI config.
---
 pkgs/by-name/si/sirit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sirit/package.nix b/pkgs/by-name/si/sirit/package.nix
index c50f977610c5..09558597a4e1 100644
--- a/pkgs/by-name/si/sirit/package.nix
+++ b/pkgs/by-name/si/sirit/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "eden-emulator";
     repo = "sirit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eiuAdnPBJAMCRbkwJkqjyaskBCa2/Cm0F3gqFwe3ePg=";
+    hash = "sha256-T4f1C33rh8KEXPyxPiIbdDUQLGT3ufTIt4XmgSsLRpA=";
   };
 
   nativeBuildInputs = [
