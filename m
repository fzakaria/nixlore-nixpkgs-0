From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] akkoma: add yuka to maintainers
Date: Wed, 23 Sep 2026 17:14:12 +0000
Message-ID: <566270.patch.4b57aaa776eb@nixpkgs.nixlore.dev>
In-Reply-To: <566270@nixpkgs.nixlore.dev>
References: <566270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566270/commits/4b57aaa776ebfc64eeabf6a9571f9ed371f44d1a
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
index c9f677eb0d23..a08be6dcbe05 100644
--- a/pkgs/by-name/ak/akkoma/package.nix
+++ b/pkgs/by-name/ak/akkoma/package.nix
@@ -92,7 +92,7 @@ beamPackages.mixRelease (finalAttrs: {
     homepage = "https://akkoma.social";
     changelog = "https://akkoma.dev/AkkomaGang/akkoma/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ yuka ];
     platforms = lib.platforms.unix;
   };
 })
