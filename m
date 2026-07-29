From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeefPlugins.lyricbar: fix version
Date: Wed, 29 Jul 2026 01:50:05 +0000
Message-ID: <546913.patch.4af0d91bdd42@nixpkgs.nixlore.dev>
In-Reply-To: <546913@nixpkgs.nixlore.dev>
References: <546913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546913/commits/4af0d91bdd42e4a29ecc687ddbeb35fff31857d0
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/plugins/lyricbar.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix b/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
index 8c2e9b34f650..68c70ccc5632 100644
--- a/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "deadbeef-lyricbar-plugin";
-  version = "unstable-2019-01-29";
+  version = "0.1-unstable-2019-01-29";
 
   src = fetchFromGitHub {
     owner = "C0rn3j";
