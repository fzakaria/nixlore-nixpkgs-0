From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: 0.9.3-unstable-2025-10-20 -> 0.9.3-unstable-2025-11-10
Date: Sat, 15 Nov 2025 14:35:26 +0000
Message-ID: <461938.patch.88c15313dcda@nixpkgs.nixlore.dev>
In-Reply-To: <461938@nixpkgs.nixlore.dev>
References: <461938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461938/commits/88c15313dcda2584bf780f966a96b6c4d75e677f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonraker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moonraker/package.nix b/pkgs/by-name/mo/moonraker/package.nix
index f34241bebd57..27511eddd42d 100644
--- a/pkgs/by-name/mo/moonraker/package.nix
+++ b/pkgs/by-name/mo/moonraker/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
-  version = "0.9.3-unstable-2025-10-20";
+  version = "0.9.3-unstable-2025-11-10";
 
   src = fetchFromGitHub {
     owner = "Arksine";
     repo = "moonraker";
-    rev = "8426f4107c7afb9adf876fce53b2cd725370523a";
-    sha256 = "sha256-gNmgUwp+OHW18Ylzzve1Ey63L5kobOoldAkr0VdfG3w=";
+    rev = "abd2026b90d86fb738c6619be3ceefcedee2006c";
+    sha256 = "sha256-Vmrvpj5Bdhn9czrswqtFiRL7GoplMcBvVs1FJTZwQxs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
