From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resterm: 1.18.2 -> 1.18.3
Date: Mon, 07 Dec 2026 22:30:26 +0000
Message-ID: <598980.patch.9e2ca12b3133@nixpkgs.nixlore.dev>
In-Reply-To: <598980@nixpkgs.nixlore.dev>
References: <598980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598980/commits/9e2ca12b3133267fe862a4fbb8723baf240c6efd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/resterm/package.nix b/pkgs/by-name/re/resterm/package.nix
index 58b85adfee61..fbbf379bfc61 100644
--- a/pkgs/by-name/re/resterm/package.nix
+++ b/pkgs/by-name/re/resterm/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "resterm";
-  version = "1.18.2";
+  version = "1.18.3";
 
   src = fetchFromGitHub {
     owner = "unkn0wn-root";
     repo = "resterm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-59AQWzNrGgcW1AZlCav0Y8mMxkrxROXVichQiuwYdGE=";
+    hash = "sha256-v63/qqK/U9yBNL29NDrlriC+Te0PpMEju5ch1KP95DU=";
   };
 
   vendorHash = "sha256-zkMcKNQPjM6IlnkttYfCwLhttVV9d56/DPN03JUen8E=";
