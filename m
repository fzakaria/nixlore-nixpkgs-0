From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par2cmdline-turbo: 1.3.0 -> 1.4.0
Date: Mon, 09 Feb 2026 13:30:28 +0000
Message-ID: <488730.patch.98efb2e9b124@nixpkgs.nixlore.dev>
In-Reply-To: <488730@nixpkgs.nixlore.dev>
References: <488730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488730/commits/98efb2e9b1245f6b3751b4020bc914389e123431
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline-turbo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/par2cmdline-turbo/package.nix b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
index 92fb641e68c4..b4a6e79cc98d 100644
--- a/pkgs/by-name/pa/par2cmdline-turbo/package.nix
+++ b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "par2cmdline-turbo";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "animetosho";
     repo = "par2cmdline-turbo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ld0oTaf1IZ0U0KMF4sW7RdTmF0CNobxjwomTLQEhpIc=";
+    hash = "sha256-7fE5BOyuAakQD/u7YTgKNKYkPhn2OHwEwQAkegc7QTQ=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
