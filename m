From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mtools: adopt
Date: Sun, 27 Sep 2026 21:29:35 +0000
Message-ID: <567661.patch.a2b1f7416de8@nixpkgs.nixlore.dev>
In-Reply-To: <567661@nixpkgs.nixlore.dev>
References: <567661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567661/commits/a2b1f7416de8f45dc502a2550e45ad94b11ab440
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
index ce6b572231e1..e17bd27222b3 100644
--- a/pkgs/by-name/mt/mtools/package.nix
+++ b/pkgs/by-name/mt/mtools/package.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
       lib.licenses.gpl3Plus
       lib.licenses.fdl13Plus
     ];
+    maintainers = [ lib.maintainers.quantenzitrone ];
   };
 })
