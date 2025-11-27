From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ragnarwm: 1.4 -> 1.5
Date: Thu, 27 Nov 2025 07:47:57 +0000
Message-ID: <465525.patch.30bfc0898862@nixpkgs.nixlore.dev>
In-Reply-To: <465525@nixpkgs.nixlore.dev>
References: <465525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465525/commits/30bfc089886264e494cc0239c2d6b1d91418c045
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ragnarwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/ragnarwm/package.nix b/pkgs/by-name/ra/ragnarwm/package.nix
index a7aff039b11e..3608c261bc0f 100644
--- a/pkgs/by-name/ra/ragnarwm/package.nix
+++ b/pkgs/by-name/ra/ragnarwm/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ragnarwm";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "cococry";
     repo = "Ragnar";
     rev = finalAttrs.version;
-    hash = "sha256-OZhIwrKEhTfkw9K8nZIwGZzxXBObseWS92Y+85HmdNs=";
+    hash = "sha256-c6MBdDujrSleXpvwTyne1AhCQD2TD4eWOr30SU4UwnA=";
   };
 
   prePatch = ''
