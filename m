From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultrastardx: 2026.10.0 -> 2026.11.0
Date: Sat, 07 Nov 2026 11:28:29 +0000
Message-ID: <584389.patch.0bb670a887db@nixpkgs.nixlore.dev>
In-Reply-To: <584389@nixpkgs.nixlore.dev>
References: <584389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584389/commits/0bb670a887db59c7de25595778b55d478342f111
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultrastardx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
index 3cf371aeb273..335c2fbea807 100644
--- a/pkgs/by-name/ul/ultrastardx/package.nix
+++ b/pkgs/by-name/ul/ultrastardx/package.nix
@@ -46,13 +46,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ultrastardx";
-  version = "2026.10.0";
+  version = "2026.11.0";
 
   src = fetchFromGitHub {
     owner = "UltraStar-Deluxe";
     repo = "USDX";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qs7vlre3KWogCnUAPBkFzXKIqpVAERcKZqtxofuPflo=";
+    hash = "sha256-1dRLxqkOSoP9bpS9D2pP8S2E1k2BylBYhXfTgsPmlKc=";
   };
 
   nativeBuildInputs = [
