From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ringing-lib: 0-unstable-2024-05-31 -> 0-unstable-2025-07-16
Date: Wed, 23 Jul 2025 21:19:55 +0000
Message-ID: <427871.patch.28a76068847f@nixpkgs.nixlore.dev>
In-Reply-To: <427871@nixpkgs.nixlore.dev>
References: <427871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427871/commits/28a76068847f33b73b341a422f4bfbaec46985a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ringing-lib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/ringing-lib/package.nix b/pkgs/by-name/ri/ringing-lib/package.nix
index 14ec2b4d7b57..9293906d1e38 100644
--- a/pkgs/by-name/ri/ringing-lib/package.nix
+++ b/pkgs/by-name/ri/ringing-lib/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ringing-lib";
-  version = "0-unstable-2024-05-31";
+  version = "0-unstable-2025-07-16";
 
   src = fetchFromGitHub {
     owner = "ringing-lib";
     repo = "ringing-lib";
-    rev = "4f791c559743499589d66dc44266cd681f6901de";
-    hash = "sha256-+P2x2ywk7Ev7GacfUONusVHjlE6bIVBeJasjlcw5kTU=";
+    rev = "838d13edb3231d8c122d3222da1b465e2018757f";
+    hash = "sha256-MO5FerQMyWDV/cV2hrY/L+JyhMojtaqPQkw8efaVu1I=";
   };
 
   nativeBuildInputs = [
