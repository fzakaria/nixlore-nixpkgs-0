From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rucio: 42.0.0 -> 42.1.0
Date: Mon, 07 Dec 2026 11:26:13 +0000
Message-ID: <598720.patch.5a9a6adc002f@nixpkgs.nixlore.dev>
In-Reply-To: <598720@nixpkgs.nixlore.dev>
References: <598720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598720/commits/5a9a6adc002ff540fbc5aba741eb8d258bf5e3b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rucio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index bf836b0f56a4..429cea84df80 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -39,13 +39,13 @@
 }:
 
 let
-  version = "42.0.0";
+  version = "42.1.0";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-Kob67neTCMjp5939GC+MrmHI7XrTHw8VZ0WYF9w/SwU=";
+    hash = "sha256-0JoRhSVuCzVWxOn8PvKhLAHCzYY+l8R1mH7f39uiGRw=";
   };
 in
 buildPythonPackage {
