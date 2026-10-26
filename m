From: "Sreedev Kodichath" <sreedev@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxinator: 3.4.1 -> 3.4.2
Date: Mon, 26 Oct 2026 18:51:08 +0000
Message-ID: <579346.patch.da20fc52b1c3@nixpkgs.nixlore.dev>
In-Reply-To: <579346@nixpkgs.nixlore.dev>
References: <579346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579346/commits/da20fc52b1c346963f4a202abfa129193cd251b8
X-GitHub-Login: sreedevk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxinator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxinator/package.nix b/pkgs/by-name/tm/tmuxinator/package.nix
index 422e2f2b92aa..21318327a896 100644
--- a/pkgs/by-name/tm/tmuxinator/package.nix
+++ b/pkgs/by-name/tm/tmuxinator/package.nix
@@ -13,8 +13,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "tmuxinator";
-  version = "3.4.1";
-  source.sha256 = "sha256-2BZgu3vybhpoScScq42yr80DYI343vqlQVQv2AOG48I=";
+  version = "3.4.2";
+  source.sha256 = "sha256-MPkHdXFC2Moqfy0ZzlmiTRRlE7JjRrYOLBv6IAPU7kw=";
 
   erubi = buildRubyGem rec {
     inherit ruby;
