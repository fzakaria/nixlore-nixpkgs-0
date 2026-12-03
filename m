From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slirp4netns: 1.3.7 -> 1.3.8
Date: Thu, 03 Dec 2026 17:15:28 +0000
Message-ID: <597117.patch.5bc54f6cf617@nixpkgs.nixlore.dev>
In-Reply-To: <597117@nixpkgs.nixlore.dev>
References: <597117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597117/commits/5bc54f6cf6171f79ccba278c4ee5518816e9473e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slirp4netns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slirp4netns/package.nix b/pkgs/by-name/sl/slirp4netns/package.nix
index 0a087b9bc622..c52923f3193a 100644
--- a/pkgs/by-name/sl/slirp4netns/package.nix
+++ b/pkgs/by-name/sl/slirp4netns/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slirp4netns";
-  version = "1.3.7";
+  version = "1.3.8";
 
   src = fetchFromGitHub {
     owner = "rootless-containers";
     repo = "slirp4netns";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jbtUnW0AExjj6ODC5AG059Q+LXmcb58v9cldxzxKNOo=";
+    sha256 = "sha256-lIUe5WVGjU6Nda2JofjtQGIJHMrKE3/guGTnhoQKh40=";
   };
 
   nativeBuildInputs = [
