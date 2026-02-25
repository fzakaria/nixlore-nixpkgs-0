From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transgui: 5.18.0-unstable-2024-10-03 -> 5.18.0-unstable-2026-02-24
Date: Wed, 25 Feb 2026 22:42:55 +0000
Message-ID: <494178.patch.72da80b0365a@nixpkgs.nixlore.dev>
In-Reply-To: <494178@nixpkgs.nixlore.dev>
References: <494178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494178/commits/72da80b0365af1a0e80ddd133599d719f13b5490
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transgui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/transgui/package.nix b/pkgs/by-name/tr/transgui/package.nix
index 0add18952d72..2b5a6958a8ee 100644
--- a/pkgs/by-name/tr/transgui/package.nix
+++ b/pkgs/by-name/tr/transgui/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "transgui";
-  version = "5.18.0-unstable-2024-10-03";
+  version = "5.18.0-unstable-2026-02-24";
 
   src = fetchFromGitHub {
     owner = "transmission-remote-gui";
     repo = "transgui";
-    rev = "8854357ece266e749e8981a93c8002465a93d8f2";
-    hash = "sha256-8ycivjjPeXBdPbqNNlO2hcre6T9sFhqg6vUfCREtd8k=";
+    rev = "da71b860d4920f7ab847a48bd8d804725ddbad7b";
+    hash = "sha256-ZrzC0Pnf4HXC/XqOCzPfhAhfUvuchW2CgX3izfQAALo=";
   };
 
   nativeBuildInputs = [
