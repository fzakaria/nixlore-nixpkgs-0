From: "lilly" <li@lly.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nm-file-secret-agent: v1.1.0 -> v1.2.0
Date: Mon, 15 Dec 2025 20:08:49 +0000
Message-ID: <471131.patch.d89721fa2606@nixpkgs.nixlore.dev>
In-Reply-To: <471131@nixpkgs.nixlore.dev>
References: <471131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471131/commits/d89721fa2606c4b3dafdb5ea7b85d2d9d82d2ad9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/lilly/nm-file-secret-agent/src/branch/main/CHANGELOG.md#v1-2-0
(cherry picked from commit 8c1bc25bd46747ad402c4fed727939dd8963eb61)
---
 pkgs/by-name/nm/nm-file-secret-agent/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nm/nm-file-secret-agent/package.nix b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
index a924b124034b..0e7aa6054298 100644
--- a/pkgs/by-name/nm/nm-file-secret-agent/package.nix
+++ b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
@@ -8,18 +8,18 @@
   nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
-  name = "nm-file-secret-agent";
-  version = "1.1.0";
+  pname = "nm-file-secret-agent";
+  version = "1.2.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "lilly";
     repo = "nm-file-secret-agent";
     rev = "v${version}";
-    hash = "sha256-FZef9qMJeQkoLvCHcsGMqr0riC98WVXntQtbt76Iev4=";
+    hash = "sha256-exU+9fN2Wt2+0lQoZS4TFPhCcoDPWEIZldRO9LKux3U=";
   };
 
-  cargoHash = "sha256-HYyL0r9YrDL22uQdypJQ7Xep9Uqt4b16bhl0D9kRByU=";
+  cargoHash = "sha256-jxeEubl1uXmnapvP2OV4jCQWoavAVPbSPL1C3fFtJlE=";
   buildInputs = [ dbus ];
   nativeBuildInputs = [ pkg-config ];
 
