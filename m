From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-sysinfo: 0-unstable-2026-11-17 -> 0-unstable-2026-11-27
Date: Sun, 29 Nov 2026 16:24:58 +0000
Message-ID: <595109.patch.c6a7b7f734e7@nixpkgs.nixlore.dev>
In-Reply-To: <595109@nixpkgs.nixlore.dev>
References: <595109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595109/commits/c6a7b7f734e743c9e85e2e40e3aeb7f32b81567d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
index 928a3727b89e..75e4e2ccb8fa 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
@@ -10,13 +10,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-ext-applet-sysinfo";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-11-27";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "cosmic-ext-applet-sysinfo";
-    rev = "82cc15b8f4a529c16d3ad12db07db85b2ac7cc71";
-    hash = "sha256-OVI1FI1Wlh1oaA7VzbDYJy2zJWrw/lSbfRiqkGlVb2A=";
+    rev = "63a524754dfaa563e9a982bb7c0a2661e7cefad5";
+    hash = "sha256-842MYnuwp2ADNs+ytdNgsRGQFpDTlBZLi85aNW/mJnk=";
   };
 
   cargoHash = "sha256-eA+qwL09F03IpRaY7JCcs2ozHR+Mm2UEdbfZFInpgzc=";
