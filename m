From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmetronome: 0.4.2 -> 0.5.1
Date: Sat, 15 Aug 2026 00:49:14 +0000
Message-ID: <552831.patch.dcc70b993125@nixpkgs.nixlore.dev>
In-Reply-To: <552831@nixpkgs.nixlore.dev>
References: <552831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552831/commits/dcc70b9931251eb6431de944709d22c5e9658608
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmetronome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gm/gmetronome/package.nix b/pkgs/by-name/gm/gmetronome/package.nix
index ab2bfefcc1f0..82e7f69271d0 100644
--- a/pkgs/by-name/gm/gmetronome/package.nix
+++ b/pkgs/by-name/gm/gmetronome/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gmetronome";
-  version = "0.4.2";
+  version = "0.5.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "dqpb";
     repo = "gmetronome";
     rev = finalAttrs.version;
-    hash = "sha256-/UWOvVeZILDR29VjBK+mFJt1hzWcOljOr7J7+cMrKtM=";
+    hash = "sha256-3GuZBGAiW/jjVte7eM0YqZ0NcFrClW/F1OfpU59jce0=";
   };
 
   nativeBuildInputs = [
