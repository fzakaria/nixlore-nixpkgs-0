From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpoller: 3.3.4 -> 3.4.1
Date: Sat, 08 Aug 2026 13:11:08 +0000
Message-ID: <550480.patch.8f09145cec6e@nixpkgs.nixlore.dev>
In-Reply-To: <550480@nixpkgs.nixlore.dev>
References: <550480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550480/commits/8f09145cec6ec08899af9a5c99b0746cc63aac66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpoller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
index 6418be441a7b..f2e4513e2dec 100644
--- a/pkgs/by-name/un/unpoller/package.nix
+++ b/pkgs/by-name/un/unpoller/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "unpoller";
-  version = "3.3.4";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "unpoller";
     repo = "unpoller";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KZ3sjKc/RWWVJxUslyNdTSo8JIXwSrOjskdFU8h86f8=";
+    hash = "sha256-izN6G2nHot1QL7Fzg4dlaWXrHfMNI+2+L2f3sofQR9A=";
   };
 
-  vendorHash = "sha256-1x7ouM8ZMyevKnAqAmGvdu+Eu+4Qm6PSlJcCpzpIMQ0=";
+  vendorHash = "sha256-b9zOKC65OHgKug5y2vQj7r3GNfMjuljoUgvPGu7CVW0=";
 
   ldflags = [
     "-w"
