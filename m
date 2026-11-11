From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qxmpp: 1.17.1 -> 1.17.2
Date: Wed, 11 Nov 2026 07:40:03 +0000
Message-ID: <586592.patch.d8e84caefe41@nixpkgs.nixlore.dev>
In-Reply-To: <586592@nixpkgs.nixlore.dev>
References: <586592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586592/commits/d8e84caefe41de15b2efea44219e27e47b6bfc96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qx/qxmpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qx/qxmpp/package.nix b/pkgs/by-name/qx/qxmpp/package.nix
index c92c2c7f6045..a45a0771b296 100644
--- a/pkgs/by-name/qx/qxmpp/package.nix
+++ b/pkgs/by-name/qx/qxmpp/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qxmpp";
-  version = "1.17.1";
+  version = "1.17.2";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
     repo = "qxmpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RHQhpSpjmf1gyuuLde9Su5GifVq2ooFQnrjOx611Xv8=";
+    hash = "sha256-YFvtKVt4KcJ/6J9wvkg/i6avUW4KpJJLPfOvJr7nYfk=";
   };
 
   nativeBuildInputs = [
