From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] particl-core: 23.2.10.0 -> 23.2.12.0
Date: Tue, 15 Sep 2026 14:22:38 +0000
Message-ID: <563596.patch.6bcfcf13f7d1@nixpkgs.nixlore.dev>
In-Reply-To: <563596@nixpkgs.nixlore.dev>
References: <563596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563596/commits/6bcfcf13f7d124384553b1f711c48c7fd487233a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/particl-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/particl-core/package.nix b/pkgs/by-name/pa/particl-core/package.nix
index 03ec5e82a981..da34b7750a67 100644
--- a/pkgs/by-name/pa/particl-core/package.nix
+++ b/pkgs/by-name/pa/particl-core/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "particl-core";
-  version = "23.2.10.0";
+  version = "23.2.12.0";
 
   src = fetchFromGitHub {
     owner = "particl";
     repo = "particl-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Iq/JOz4EIgcGS5bsGxau0IWuFFv46mlAMWTRIHvYyng=";
+    hash = "sha256-w5M7+AGqXUhBmXCwNF/4irwrKsPRyU/FL006S056A1o=";
   };
 
   nativeBuildInputs = [
