From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinchflat: 2025.6.6 -> 2025.9.26
Date: Mon, 10 Nov 2025 01:15:14 +0000
Message-ID: <460214.patch.962b1194fe42@nixpkgs.nixlore.dev>
In-Reply-To: <460214@nixpkgs.nixlore.dev>
References: <460214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460214/commits/962b1194fe42ba55b29dbdaa6cbf4cb6a5233164
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kieraneglin/pinchflat/releases/tag/v2025.9.26
---
 pkgs/by-name/pi/pinchflat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinchflat/package.nix b/pkgs/by-name/pi/pinchflat/package.nix
index acc47a2fa5a6..15d42ce350d7 100644
--- a/pkgs/by-name/pi/pinchflat/package.nix
+++ b/pkgs/by-name/pi/pinchflat/package.nix
@@ -15,12 +15,12 @@
 }:
 beamPackages.mixRelease rec {
   pname = "pinchflat";
-  version = "2025.6.6";
+  version = "2025.9.26";
   src = fetchFromGitHub {
     owner = "kieraneglin";
     repo = "pinchflat";
     rev = "v${version}";
-    hash = "sha256-5hHueaA0QGTDr4wViZMBpBFhPnl8uAaxy72LMHgZdWU=";
+    hash = "sha256-45lw/48WTlfwTMWsCryNY3g3W9Ff31vMvw0W9znAJGk=";
 
   };
 
