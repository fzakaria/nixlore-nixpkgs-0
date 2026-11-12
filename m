From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] htmlcxx: add myself as maintainer
Date: Thu, 12 Nov 2026 11:45:10 +0000
Message-ID: <587152.patch.e2a182469b19@nixpkgs.nixlore.dev>
In-Reply-To: <587152@nixpkgs.nixlore.dev>
References: <587152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587152/commits/e2a182469b1937b5622da02ba253b267ba9fe2c7
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htmlcxx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ht/htmlcxx/package.nix b/pkgs/by-name/ht/htmlcxx/package.nix
index 28cc75df32ac..9e2266e6c624 100644
--- a/pkgs/by-name/ht/htmlcxx/package.nix
+++ b/pkgs/by-name/ht/htmlcxx/package.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "htmlcxx";
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ highghlow ];
   };
 })
