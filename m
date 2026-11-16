From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resterm: 1.17.2 -> 1.18.2
Date: Mon, 16 Nov 2026 13:30:31 +0000
Message-ID: <589015.patch.4cc6972ea4be@nixpkgs.nixlore.dev>
In-Reply-To: <589015@nixpkgs.nixlore.dev>
References: <589015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589015/commits/4cc6972ea4bee1e10f13fea68ab29ff2c746c93e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/resterm/package.nix b/pkgs/by-name/re/resterm/package.nix
index 9df33fd6ff5e..58b85adfee61 100644
--- a/pkgs/by-name/re/resterm/package.nix
+++ b/pkgs/by-name/re/resterm/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "resterm";
-  version = "1.17.2";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "unkn0wn-root";
     repo = "resterm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oTedc9TVh8VAR//qayjdJ2F9x7K1htbFkpy1txZe/ck=";
+    hash = "sha256-59AQWzNrGgcW1AZlCav0Y8mMxkrxROXVichQiuwYdGE=";
   };
 
   vendorHash = "sha256-zkMcKNQPjM6IlnkttYfCwLhttVV9d56/DPN03JUen8E=";
