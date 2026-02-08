From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom: v12.5 -> v13
Date: Sun, 08 Feb 2026 00:59:34 +0000
Message-ID: <488155.patch.bda4d0e2243a@nixpkgs.nixlore.dev>
In-Reply-To: <488155@nixpkgs.nixlore.dev>
References: <488155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488155/commits/bda4d0e2243ae985d9730e6c2fe0d1ee899faed9
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index 61efbb593b3c..6eb2ec459018 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "picom";
-  version = "12.5";
+  version = "13";
 
   src = fetchFromGitHub {
     owner = "yshui";
     repo = "picom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H8IbzzrzF1c63MXbw5mqoll3H+vgcSVpijrlSDNkc+o=";
+    hash = "sha256-g+ercK7yTtTgnPRLgIcQeDbKOmZDkfq3oflN6AyoAXU=";
     fetchSubmodules = true;
   };
 
