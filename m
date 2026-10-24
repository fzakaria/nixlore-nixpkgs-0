From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot-node-agent: 1.36.1 -> 1.38.2
Date: Sat, 24 Oct 2026 00:20:17 +0000
Message-ID: <578102.patch.ca56bc180867@nixpkgs.nixlore.dev>
In-Reply-To: <578102@nixpkgs.nixlore.dev>
References: <578102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578102/commits/ca56bc18086701445561bc57c42cc8135f20df8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot-node-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coroot-node-agent/package.nix b/pkgs/by-name/co/coroot-node-agent/package.nix
index e99a6569febb..85646a9a4e42 100644
--- a/pkgs/by-name/co/coroot-node-agent/package.nix
+++ b/pkgs/by-name/co/coroot-node-agent/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "coroot-node-agent";
-  version = "1.36.1";
+  version = "1.38.2";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot-node-agent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tFNzgelcA94tFNA7IAV66w8atIn7h0ABCsCOf6ISbfo=";
+    hash = "sha256-p5OKAqTcFdH85Bjpnye65E3xg6cPPejFr8oqB2aaMtw=";
   };
 
-  vendorHash = "sha256-qnmKY7pYkvVj0WOa3xm3Uxg7zZ3Y41USzf5Gdf+gHTM=";
+  vendorHash = "sha256-F5vu40g4KCmFIsU0zA6/4bBtTKtZ5oXWwQjTtoD62K0=";
 
   buildInputs = [ systemdLibs ];
 
