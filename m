From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonivox: 4.0.1 -> 4.0.2
Date: Mon, 07 Sep 2026 15:56:01 +0000
Message-ID: <560924.patch.a5a7d5bbfb75@nixpkgs.nixlore.dev>
In-Reply-To: <560924@nixpkgs.nixlore.dev>
References: <560924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560924/commits/a5a7d5bbfb75146d4af0b685f4ae2c5bdaee3bf9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonivox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sonivox/package.nix b/pkgs/by-name/so/sonivox/package.nix
index 5f49951e1ddd..6df12dcf67a9 100644
--- a/pkgs/by-name/so/sonivox/package.nix
+++ b/pkgs/by-name/so/sonivox/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sonivox";
-  version = "4.0.1";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "EmbeddedSynth";
     repo = "sonivox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6ybGHlgI/1uyFNzSiIC4l7FQ6gVJw35NrdpooygnnQo=";
+    hash = "sha256-FExMOhE2iz/FDCldryG1eqxJF/JvYHczyrQ8r0OL6Es=";
   };
 
   nativeBuildInputs = [ cmake ];
