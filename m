From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] sdr-j-fm: fix unstable version attribute
Date: Tue, 14 Oct 2025 20:04:14 +0000
Message-ID: <452043.patch.dfba9958f377@nixpkgs.nixlore.dev>
In-Reply-To: <452043@nixpkgs.nixlore.dev>
References: <452043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452043/commits/dfba9958f377aa705593f5759ba21c8b7bf60109
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdr-j-fm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
index cc588fdff082..14c004121597 100644
--- a/pkgs/by-name/sd/sdr-j-fm/package.nix
+++ b/pkgs/by-name/sd/sdr-j-fm/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdr-j-fm";
-  version = "3.20-2025-10-07";
+  version = "3.20-unstable-2025-10-07";
 
   src = fetchFromGitHub {
     owner = "JvanKatwijk";
