From: "TutchMe" <hoooper10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangowc: 0.12.8 -> 0.14.2
Date: Sat, 13 Jun 2026 20:57:43 +0000
Message-ID: <531471.patch.4950a762da8f@nixpkgs.nixlore.dev>
In-Reply-To: <531471@nixpkgs.nixlore.dev>
References: <531471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531471/commits/4950a762da8f9b2ac86c546f749d9d110d2b06f1
X-GitHub-Login: TutchMe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangowc/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
index 73d105379d7a..5ea14d215d3b 100644
--- a/pkgs/by-name/ma/mangowc/package.nix
+++ b/pkgs/by-name/ma/mangowc/package.nix
@@ -20,16 +20,17 @@
   scenefx,
   wlroots_0_19,
   libGL,
+  cjson,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangowc";
-  version = "0.12.8";
+  version = "0.14.2";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-k9qFn9I+eeAq1kBfw6QRLRMDb6sIV+pgd5zpKNoc1ck=";
+    hash = "sha256-/sKbjzbftTgjvTmlPx5navYSPYcxyD4Pao0Ef1RJD54=";
   };
 
   nativeBuildInputs = [
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     wlroots_0_19
     scenefx
     libGL
+    cjson
   ]
   ++ lib.optionals enableXWayland [
     libx11
