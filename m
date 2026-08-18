From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpoller: 3.4.1 -> 3.5.0
Date: Tue, 18 Aug 2026 17:20:54 +0000
Message-ID: <553994.patch.1c31e9657ffd@nixpkgs.nixlore.dev>
In-Reply-To: <553994@nixpkgs.nixlore.dev>
References: <553994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553994/commits/1c31e9657ffd3ad1cb3580a8504ec7a5b7b60dc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpoller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
index f2e4513e2dec..e19c554bf849 100644
--- a/pkgs/by-name/un/unpoller/package.nix
+++ b/pkgs/by-name/un/unpoller/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "unpoller";
-  version = "3.4.1";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "unpoller";
     repo = "unpoller";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-izN6G2nHot1QL7Fzg4dlaWXrHfMNI+2+L2f3sofQR9A=";
+    hash = "sha256-VLGURSaFCtGYHEq9wZt7dOCxOS/EqHizw9dmutYWIuQ=";
   };
 
-  vendorHash = "sha256-b9zOKC65OHgKug5y2vQj7r3GNfMjuljoUgvPGu7CVW0=";
+  vendorHash = "sha256-Im99hlpLDDIbxVusNgaNDKwN/axyPrd0nHj486qR94k=";
 
   ldflags = [
     "-w"
