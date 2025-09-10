From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.bobthefish: 0-unstable-2023-06-16 -> 0-unstable-2024-09-24
Date: Wed, 10 Sep 2025 14:20:37 +0000
Message-ID: <441791.patch.7a5977277e62@nixpkgs.nixlore.dev>
In-Reply-To: <441791@nixpkgs.nixlore.dev>
References: <441791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441791/commits/7a5977277e620a28ec937cb4515a7e580327d92c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5236a918f92ea7a06676c7631a69c81b9ca8fab)
---
 pkgs/shells/fish/plugins/bobthefish.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/bobthefish.nix b/pkgs/shells/fish/plugins/bobthefish.nix
index b2c723b275e9..c5bf4ce50a34 100644
--- a/pkgs/shells/fish/plugins/bobthefish.nix
+++ b/pkgs/shells/fish/plugins/bobthefish.nix
@@ -5,13 +5,13 @@
 }:
 buildFishPlugin {
   pname = "bobthefish";
-  version = "0-unstable-2023-06-16";
+  version = "0-unstable-2024-09-24";
 
   src = fetchFromGitHub {
     owner = "oh-my-fish";
     repo = "theme-bobthefish";
-    rev = "c2c47dc964a257131b3df2a127c2631b4760f3ec";
-    sha256 = "sha256-LB4g+EA3C7OxTuHfcxfgl8IVBe5NufFc+5z9VcS0Bt0=";
+    rev = "e3b4d4eafc23516e35f162686f08a42edf844e40";
+    sha256 = "sha256-cXOYvdn74H4rkMWSC7G6bT4wa9d3/3vRnKed2ixRnuA=";
   };
 
   meta = with lib; {
