From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emote: 5.2.0 -> 5.2.1
Date: Fri, 27 Nov 2026 07:36:28 +0000
Message-ID: <593999.patch.54b5bd14ff04@nixpkgs.nixlore.dev>
In-Reply-To: <593999@nixpkgs.nixlore.dev>
References: <593999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593999/commits/54b5bd14ff04a5ae038caa72a90df4f80fd474c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emote/package.nix b/pkgs/by-name/em/emote/package.nix
index 2ca08867320f..46cf955953bd 100644
--- a/pkgs/by-name/em/emote/package.nix
+++ b/pkgs/by-name/em/emote/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "emote";
-  version = "5.2.0";
+  version = "5.2.1";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "tom-james-watson";
     repo = "Emote";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C5Ycew0Y+G08ItujlqgHIEiC85me9+md9OUzFtJhS3w=";
+    hash = "sha256-1ySZEiZbT9u9YRn+rZS39dWecvbLmMZS2r8aAnIMyI8=";
   };
 
   nativeBuildInputs = [
