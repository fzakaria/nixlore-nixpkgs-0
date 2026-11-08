From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2026-10-26 -> 8.2-unstable-2026-10-28
Date: Sun, 08 Nov 2026 04:31:54 +0000
Message-ID: <584825.patch.9124548f1fec@nixpkgs.nixlore.dev>
In-Reply-To: <584825@nixpkgs.nixlore.dev>
References: <584825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584825/commits/9124548f1feceef68458f5b878b2b129482feffd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index 1264590bbac2..fa0d4349131e 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -8,13 +8,13 @@
 
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2026-10-26";
+  version = "8.2-unstable-2026-10-28";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "a83db87a09447705e7f3006e865b9056a7a300e5";
-    hash = "sha256-2Xr0wScLkU97H/nOEo80i4qfBD9wm89SRnlFhEVi1XQ=";
+    rev = "dbd5343cd80d8f2980630231daeefc7ad9b7b456";
+    hash = "sha256-Cca3NxON/g3SqQ8xrt/yYXjrHIQ24ADRM8hg28ci87I=";
   };
 
   dontVersionCheck = true;
