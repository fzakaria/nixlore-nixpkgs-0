From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] evolve-core: use flutter329
Date: Sun, 26 Oct 2025 23:58:07 +0000
Message-ID: <456040.patch.08bee0d36eb6@nixpkgs.nixlore.dev>
In-Reply-To: <456040@nixpkgs.nixlore.dev>
References: <456040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456040/commits/08bee0d36eb69e11821a599ab5a4993abd41de77
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evolve-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evolve-core/package.nix b/pkgs/by-name/ev/evolve-core/package.nix
index 4c94f52eaf3f..aa1600caf939 100644
--- a/pkgs/by-name/ev/evolve-core/package.nix
+++ b/pkgs/by-name/ev/evolve-core/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
   fetchFromGitHub,
-  flutter327,
+  flutter329,
   makeDesktopItem,
   copyDesktopItems,
 }:
 
-flutter327.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "evolve-core";
   version = "1.7";
 
