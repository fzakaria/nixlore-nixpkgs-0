From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] particl-core: 23.2.9.0 -> 23.2.10.0
Date: Sun, 14 Jun 2026 02:26:47 +0000
Message-ID: <531538.patch.a11f01c6948e@nixpkgs.nixlore.dev>
In-Reply-To: <531538@nixpkgs.nixlore.dev>
References: <531538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531538/commits/a11f01c6948ee03334130fd6696a8c59fa96d488
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/particl-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/particl-core/package.nix b/pkgs/by-name/pa/particl-core/package.nix
index d018c782d470..c134730760dc 100644
--- a/pkgs/by-name/pa/particl-core/package.nix
+++ b/pkgs/by-name/pa/particl-core/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "particl-core";
-  version = "23.2.9.0";
+  version = "23.2.10.0";
 
   src = fetchFromGitHub {
     owner = "particl";
     repo = "particl-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g/RNr2IxipoDlPfkzE8ou1wOTFrUYp7MuNoWklsyBjU=";
+    hash = "sha256-Iq/JOz4EIgcGS5bsGxau0IWuFFv46mlAMWTRIHvYyng=";
   };
 
   nativeBuildInputs = [
