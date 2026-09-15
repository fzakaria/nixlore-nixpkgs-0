From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k3s: k3s_1_35 -> k3s_1_36
Date: Tue, 15 Sep 2026 20:59:18 +0000
Message-ID: <563705.patch.debd9e764e52@nixpkgs.nixlore.dev>
In-Reply-To: <563705@nixpkgs.nixlore.dev>
References: <563705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563705/commits/debd9e764e527a3bd3c3b3fa61759f862f201fb3
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stable version according to https://update.k3s.io/v1-release/channels
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83a030c1f6c4..1638208d76ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8765,7 +8765,7 @@ with pkgs;
     k3s_1_36
     k3s_1_37
     ;
-  k3s = k3s_1_35;
+  k3s = k3s_1_36;
 
   kotatogram-desktop =
     callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop
