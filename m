From: "Nick DeGroot" <nick@nickthegroot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxinator: 3.3.5 -> 3.3.7
Date: Tue, 09 Dec 2025 03:11:29 +0000
Message-ID: <469161.patch.d4eb45c875e1@nixpkgs.nixlore.dev>
In-Reply-To: <469161@nixpkgs.nixlore.dev>
References: <469161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469161/commits/d4eb45c875e188f6842cf9ec66110fd4b343d89b
X-GitHub-Login: nickthegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxinator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxinator/package.nix b/pkgs/by-name/tm/tmuxinator/package.nix
index 4bdf64a35444..25b9d2b783ae 100644
--- a/pkgs/by-name/tm/tmuxinator/package.nix
+++ b/pkgs/by-name/tm/tmuxinator/package.nix
@@ -13,8 +13,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "tmuxinator";
-  version = "3.3.5";
-  source.sha256 = "sha256-lkP0gCjMCcc8MpOA7aLrQut7jkpaZt9v9GWqh4C/JyE=";
+  version = "3.3.7";
+  source.sha256 = "sha256-z0E/zS6o8MXW4Gi6KqtusRtPpUBa5XhGMAsNJGZxL7I=";
 
   erubi = buildRubyGem rec {
     inherit ruby;
