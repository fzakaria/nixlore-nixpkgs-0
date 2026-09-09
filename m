From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par2cmdline: 1.3.0 -> 1.4.0
Date: Wed, 09 Sep 2026 14:08:29 +0000
Message-ID: <561617.patch.7173277b57e2@nixpkgs.nixlore.dev>
In-Reply-To: <561617@nixpkgs.nixlore.dev>
References: <561617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561617/commits/7173277b57e2b75f042a2d6e5a4e57284264be5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/par2cmdline/package.nix b/pkgs/by-name/pa/par2cmdline/package.nix
index 320251d6df99..ed6359138388 100644
--- a/pkgs/by-name/pa/par2cmdline/package.nix
+++ b/pkgs/by-name/pa/par2cmdline/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "par2cmdline";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "Parchive";
     repo = "par2cmdline";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-TEWfkjyjqG5cRsVkckIoIo/+/LwhwH1GVivX6Dpvpxw=";
+    sha256 = "sha256-hBuen7Gr5UQhAmPKFX1rmt4ZjkT0F3hPC/08qEVlX7E=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
