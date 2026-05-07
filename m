From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] therion: 6.3.4 -> 6.4.0
Date: Thu, 07 May 2026 19:14:45 +0000
Message-ID: <517787.patch.b497e59ae99a@nixpkgs.nixlore.dev>
In-Reply-To: <517787@nixpkgs.nixlore.dev>
References: <517787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517787/commits/b497e59ae99a6fa1f1b04fc784c87ec238f5336a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/therion/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/therion/package.nix b/pkgs/by-name/th/therion/package.nix
index b143aef21a8f..78b07ebca560 100644
--- a/pkgs/by-name/th/therion/package.nix
+++ b/pkgs/by-name/th/therion/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "therion";
-  version = "6.3.4";
+  version = "6.4.0";
 
   src = fetchFromGitHub {
     owner = "therion";
     repo = "therion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kus5MoiUrLadpzq0wPB+J85F0RVva7NAYM6E6HX4eJ8=";
+    hash = "sha256-TiyoNYk+wWXyNytQwr5EfRSWzNc42LX3qjMV9M+dsx0=";
   };
 
   nativeBuildInputs = [
