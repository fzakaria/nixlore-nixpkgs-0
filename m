From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schismtracker: 20251014 -> 20260524
Date: Sun, 31 May 2026 15:16:33 +0000
Message-ID: <526389.patch.2edce34e5244@nixpkgs.nixlore.dev>
In-Reply-To: <526389@nixpkgs.nixlore.dev>
References: <526389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526389/commits/2edce34e5244d1cd7b1da0ea8b06fd6b2aa3fbf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schismtracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schismtracker/package.nix b/pkgs/by-name/sc/schismtracker/package.nix
index 209edd2a2af1..ecd58bf89798 100644
--- a/pkgs/by-name/sc/schismtracker/package.nix
+++ b/pkgs/by-name/sc/schismtracker/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schismtracker";
-  version = "20251014";
+  version = "20260524";
 
   src = fetchFromGitHub {
     owner = "schismtracker";
     repo = "schismtracker";
     tag = finalAttrs.version;
-    hash = "sha256-N1wCOR7Su3PllzrffkwB6LfhZlol1/4dVegySzJlH28=";
+    hash = "sha256-BohXd4AafM2odrAO/d25B7ZBKDLrmdzOtshlIJeYtZI=";
   };
 
   # If we let it try to get the version from git, it will fail and fall back
