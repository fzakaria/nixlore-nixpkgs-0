From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: 0.9.3-unstable-2025-07-08 -> 0.9.3-unstable-2025-07-16
Date: Thu, 17 Jul 2025 21:51:37 +0000
Message-ID: <426216.patch.9eb6b2aebc4f@nixpkgs.nixlore.dev>
In-Reply-To: <426216@nixpkgs.nixlore.dev>
References: <426216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426216/commits/9eb6b2aebc4f517947c462bfe21565db67513a56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonraker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moonraker/package.nix b/pkgs/by-name/mo/moonraker/package.nix
index aa7388a913d9..4590494ac88b 100644
--- a/pkgs/by-name/mo/moonraker/package.nix
+++ b/pkgs/by-name/mo/moonraker/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
-  version = "0.9.3-unstable-2025-07-08";
+  version = "0.9.3-unstable-2025-07-16";
 
   src = fetchFromGitHub {
     owner = "Arksine";
     repo = "moonraker";
-    rev = "06cdffa169109f5ca1309903ad0ee7c2f7f62111";
-    sha256 = "sha256-zTwC96WdlUsHCi1a1Owaun207AzbvDTT5SvhLaZmTVM=";
+    rev = "b1b515a1fb444be161b73776c5250e013e2550f8";
+    sha256 = "sha256-YY+5LHYDh6ZuocUeDBux15wM8X1M8yp6C3LO2mlNVD8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
