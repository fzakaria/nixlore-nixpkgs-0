From: "theunpleasantowl" <theunpleasantowl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider: mark as broken (fails to launch in any graphical session)
Date: Sun, 12 Apr 2026 16:25:54 +0000
Message-ID: <509300.patch.48ea61c648c9@nixpkgs.nixlore.dev>
In-Reply-To: <509300@nixpkgs.nixlore.dev>
References: <509300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509300/commits/48ea61c648c9bd957acc00a5eadab2c9cb3b9512
X-GitHub-Login: theunpleasantowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ci/cider/package.nix b/pkgs/by-name/ci/cider/package.nix
index 3b31bce8d851..227c507862e8 100644
--- a/pkgs/by-name/ci/cider/package.nix
+++ b/pkgs/by-name/ci/cider/package.nix
@@ -37,5 +37,6 @@ appimageTools.wrapType2 rec {
     mainProgram = "cider";
     maintainers = [ lib.maintainers.cigrainger ];
     platforms = [ "x86_64-linux" ];
+    broken = true;
   };
 }
