From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] miniupnpd: add liff as a maintainer
Date: Wed, 23 Sep 2026 14:48:42 +0000
Message-ID: <566225.patch.94c4a3be54e6@nixpkgs.nixlore.dev>
In-Reply-To: <566225@nixpkgs.nixlore.dev>
References: <566225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566225/commits/94c4a3be54e6c6c587886662542f6d72291d7359
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index 866d90da10be..e4bd3d9fbbe1 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -124,5 +124,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     license = lib.licenses.bsd3;
     mainProgram = "miniupnpd";
+    maintainers = with lib.maintainers; [ liff ];
   };
 }
