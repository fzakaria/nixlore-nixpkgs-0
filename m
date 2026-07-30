From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpfmon: 2.53 -> 2.60
Date: Thu, 30 Jul 2026 00:34:58 +0000
Message-ID: <547259.patch.4fa8ba9ea6f9@nixpkgs.nixlore.dev>
In-Reply-To: <547259@nixpkgs.nixlore.dev>
References: <547259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547259/commits/4fa8ba9ea6f9bed7762bebaf3c07582ef3656aca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpfmon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bp/bpfmon/package.nix b/pkgs/by-name/bp/bpfmon/package.nix
index 37881e460c7f..1d3e302df8e4 100644
--- a/pkgs/by-name/bp/bpfmon/package.nix
+++ b/pkgs/by-name/bp/bpfmon/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bpfmon";
-  version = "2.53";
+  version = "2.60";
 
   src = fetchFromGitHub {
     owner = "bbonev";
     repo = "bpfmon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+W+3RLvgXXtUImzLkJr9mSWExvAUgjMp+lR9sg14VaY=";
+    hash = "sha256-VJmDFLffD/uPZnXQGNnQg0+NkvqbnVulpg2ve4VVhpc=";
   };
 
   buildInputs = [
