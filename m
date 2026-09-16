From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnote: 50.1 -> 51.0
Date: Wed, 16 Sep 2026 10:36:01 +0000
Message-ID: <563846.patch.a71bf0c2c5c1@nixpkgs.nixlore.dev>
In-Reply-To: <563846@nixpkgs.nixlore.dev>
References: <563846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563846/commits/a71bf0c2c5c196696dfa289d6c9c406f515c4819
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnote/package.nix b/pkgs/by-name/gn/gnote/package.nix
index 186d68a42163..a5b7700c5a6f 100644
--- a/pkgs/by-name/gn/gnote/package.nix
+++ b/pkgs/by-name/gn/gnote/package.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnote";
-  version = "50.1";
+  version = "51.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnote/${lib.versions.major version}/gnote-${version}.tar.xz";
-    hash = "sha256-vtc0VUrPMXuSK3RiNprlLbzNzV9NInFMJnxeMFW9mLI=";
+    hash = "sha256-KkXmu+HLX3mdeZvRehcT7h+Q4GdF974hbjDAdD2UZrw=";
   };
 
   buildInputs = [
