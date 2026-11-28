From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot-node-agent: 1.38.2 -> 1.38.3
Date: Sat, 28 Nov 2026 12:03:28 +0000
Message-ID: <594553.patch.288c7ec745bc@nixpkgs.nixlore.dev>
In-Reply-To: <594553@nixpkgs.nixlore.dev>
References: <594553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594553/commits/288c7ec745bc21b255164b1a30d65ab6baf762c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot-node-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coroot-node-agent/package.nix b/pkgs/by-name/co/coroot-node-agent/package.nix
index 85646a9a4e42..4392e6bae07c 100644
--- a/pkgs/by-name/co/coroot-node-agent/package.nix
+++ b/pkgs/by-name/co/coroot-node-agent/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "coroot-node-agent";
-  version = "1.38.2";
+  version = "1.38.3";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot-node-agent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-p5OKAqTcFdH85Bjpnye65E3xg6cPPejFr8oqB2aaMtw=";
+    hash = "sha256-whN5u2i1NWkMwhfys1s/KaDkDR5zANUJE/5+7Whr/JA=";
   };
 
   vendorHash = "sha256-F5vu40g4KCmFIsU0zA6/4bBtTKtZ5oXWwQjTtoD62K0=";
