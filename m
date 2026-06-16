From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simulide: 1.1.0-SR1 -> 1.1.0-SR2
Date: Tue, 16 Jun 2026 11:38:59 +0000
Message-ID: <532291.patch.46abf328c496@nixpkgs.nixlore.dev>
In-Reply-To: <532291@nixpkgs.nixlore.dev>
References: <532291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532291/commits/46abf328c49659f3d2a1ee4a3052950a9ec03c99
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b23142a1b30a31bc8aca22ce4749d7eada1b870)
---
 pkgs/by-name/si/simulide/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 3dfb24aafb63..32885ea59133 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -29,19 +29,20 @@ let
       };
     };
     "1.1.0" = rec {
-      release = "SR1";
-      rev = "2005";
-      src = fetchbzr {
-        url = "https://code.launchpad.net/~arcachofo/simulide/1.1.0";
-        sha256 = "sha256-YVQduUjPQF5KxMlm730FZTShHP/7JEcAMIFn+mQITrQ=";
+      release = "SR2";
+      rev = "28965e3bd6dd118598db1f5639ce1cf2e3c56e36";
+      src = fetchFromGitHub {
+        owner = "Arcachofo";
+        repo = "SimuliDE_110";
         inherit rev;
+        hash = "sha256-Ec72OE4xBlanFFzrrGu0lTY2BEVu7slc1+ZDFr8lUT8=";
       };
     };
     "1.2.0" = rec {
       release = "RC1";
       rev = "da3a925491fab9fa2a8633d18e45f8e1b576c9d2";
       src = fetchFromGitHub {
-        owner = "eeTools";
+        owner = "Arcachofo";
         repo = "SimulIDE-dev";
         hash = "sha256-6Gh0efBizDK1rUNkyU+/ysj7QwkAs3kTA1mQZYFb/pI=";
         inherit rev;
