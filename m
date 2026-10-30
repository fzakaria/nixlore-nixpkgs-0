From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slirp4netns: 1.3.6 -> 1.3.7
Date: Fri, 30 Oct 2026 17:49:58 +0000
Message-ID: <581060.patch.f9967739bb2c@nixpkgs.nixlore.dev>
In-Reply-To: <581060@nixpkgs.nixlore.dev>
References: <581060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581060/commits/f9967739bb2c3001c1189ab04549bd7a085ba49e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slirp4netns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slirp4netns/package.nix b/pkgs/by-name/sl/slirp4netns/package.nix
index 31cf8841be9e..0a087b9bc622 100644
--- a/pkgs/by-name/sl/slirp4netns/package.nix
+++ b/pkgs/by-name/sl/slirp4netns/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slirp4netns";
-  version = "1.3.6";
+  version = "1.3.7";
 
   src = fetchFromGitHub {
     owner = "rootless-containers";
     repo = "slirp4netns";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vjOIIIlOmidAgkZEiwO9rXAKQUOMFNe8NROBOF5nJQ8=";
+    sha256 = "sha256-jbtUnW0AExjj6ODC5AG059Q+LXmcb58v9cldxzxKNOo=";
   };
 
   nativeBuildInputs = [
