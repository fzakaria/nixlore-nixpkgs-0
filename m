From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lixPackageSets.stable.nix-init: override nurl
Date: Mon, 09 Feb 2026 03:17:45 +0000
Message-ID: <488574.patch.c6c889903d3f@nixpkgs.nixlore.dev>
In-Reply-To: <488574@nixpkgs.nixlore.dev>
References: <488574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488574/commits/c6c889903d3f1d3d8305da620cf5167239de5ab1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index c1f5c0f8260a..32e44cd9e39c 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -144,6 +144,7 @@ let
 
           nix-init = nix-init.override {
             nix = self.lix;
+            inherit (self) nurl;
           };
 
           nurl = nurl.override {
