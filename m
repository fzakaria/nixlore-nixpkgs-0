From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <a@kli.mov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small: add ncdu
Date: Fri, 04 Dec 2026 19:40:03 +0000
Message-ID: <597623.patch.1be943225539@nixpkgs.nixlore.dev>
In-Reply-To: <597623@nixpkgs.nixlore.dev>
References: <597623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597623/commits/1be943225539a275cbd2d1996fde6a36350f4cef
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 8db36109abf7..799d6a65d1a0 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -98,6 +98,7 @@ rec {
       jdk
       linux
       mariadb
+      ncdu
       nginx
       nodejs
       openssh
