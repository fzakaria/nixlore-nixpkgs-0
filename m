From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts: 2026.10.01 -> 2026.11.01
Date: Wed, 04 Nov 2026 10:08:27 +0000
Message-ID: <583127.patch.556dcfa08b79@nixpkgs.nixlore.dev>
In-Reply-To: <583127@nixpkgs.nixlore.dev>
References: <583127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583127/commits/556dcfa08b7940df41b1ab793eb836ed565700ec
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
index 122565091b40..b3b5443167bc 100644
--- a/pkgs/by-name/no/noto-fonts/package.nix
+++ b/pkgs/by-name/no/noto-fonts/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "noto-fonts${suffix}";
-  version = "2026.10.01";
+  version = "2026.11.01";
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notofonts.github.io";
     tag = "noto-monthly-release-${finalAttrs.version}";
-    hash = "sha256-j/mjZB1OKnPrVkd3RJ1kFRBEneqvSI9qvNtYzKXANOo=";
+    hash = "sha256-OO/2s6/N1UM5vtTPsvQgVAWh46rDfkm1iKPSv+ebpE8=";
   };
 
   nativeBuildInputs = [
