From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urn-timer: 0-unstable-2025-10-18 -> 0-unstable-2026-01-18
Date: Sat, 24 Jan 2026 22:59:18 +0000
Message-ID: <483490.patch.3647d92e79f6@nixpkgs.nixlore.dev>
In-Reply-To: <483490@nixpkgs.nixlore.dev>
References: <483490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483490/commits/3647d92e79f66de846a0db97a44a4728bcabf405
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urn-timer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/urn-timer/package.nix b/pkgs/by-name/ur/urn-timer/package.nix
index 6ed09a4b14e8..ceacb81c3acf 100644
--- a/pkgs/by-name/ur/urn-timer/package.nix
+++ b/pkgs/by-name/ur/urn-timer/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "urn-timer";
-  version = "0-unstable-2025-10-18";
+  version = "0-unstable-2026-01-18";
 
   src = fetchFromGitHub {
     owner = "paoloose";
     repo = "urn";
-    rev = "cae0763f7d5c0d895faf6d2ab7448d1b05b60dff";
-    hash = "sha256-jG+Xibdsu53/aycUf/TzsQtegGY/buwswJ9ediZIJ4w=";
+    rev = "e1c96fff0ee9763d35b0370deb4cbbbf805acdba";
+    hash = "sha256-Iwne0R8qxrk7hvpUUD98cFwr+Izfw7dAqd0HFtwJ2KU=";
   };
 
   nativeBuildInputs = [
