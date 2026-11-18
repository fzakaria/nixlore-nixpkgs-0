From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ibus: add pineapplehunter as maintainer
Date: Wed, 18 Nov 2026 17:04:02 +0000
Message-ID: <589998.patch.b2b145c482a9@nixpkgs.nixlore.dev>
In-Reply-To: <589998@nixpkgs.nixlore.dev>
References: <589998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589998/commits/b2b145c482a96ed7354fa575b101bc42b30feca4
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index 326ae29911e5..be96e77ee4ed 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -216,6 +216,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     mainProgram = "ibus";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.pineapplehunter ];
   };
 })
