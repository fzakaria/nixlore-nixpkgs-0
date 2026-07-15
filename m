From: "Sreedev Kodichath" <sreedev@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxinator: 3.3.7 -> 3.4.1
Date: Wed, 15 Jul 2026 17:58:22 +0000
Message-ID: <542311.patch.44899d596ab3@nixpkgs.nixlore.dev>
In-Reply-To: <542311@nixpkgs.nixlore.dev>
References: <542311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542311/commits/44899d596ab3f31c7dfc8104d3aa2863855915d8
X-GitHub-Login: sreedevk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxinator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxinator/package.nix b/pkgs/by-name/tm/tmuxinator/package.nix
index 075094e5c143..422e2f2b92aa 100644
--- a/pkgs/by-name/tm/tmuxinator/package.nix
+++ b/pkgs/by-name/tm/tmuxinator/package.nix
@@ -13,8 +13,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "tmuxinator";
-  version = "3.3.7";
-  source.sha256 = "sha256-z0E/zS6o8MXW4Gi6KqtusRtPpUBa5XhGMAsNJGZxL7I=";
+  version = "3.4.1";
+  source.sha256 = "sha256-2BZgu3vybhpoScScq42yr80DYI343vqlQVQv2AOG48I=";
 
   erubi = buildRubyGem rec {
     inherit ruby;
