From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alliance: mark broken
Date: Thu, 19 Feb 2026 10:52:19 +0000
Message-ID: <492053.patch.d14baf99f9d6@nixpkgs.nixlore.dev>
In-Reply-To: <492053@nixpkgs.nixlore.dev>
References: <492053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492053/commits/d14baf99f9d6c7d17d05e0ad86c1d28b05367641
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alliance/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alliance/package.nix b/pkgs/by-name/al/alliance/package.nix
index 02a0552ba0de..1e2147b38558 100644
--- a/pkgs/by-name/al/alliance/package.nix
+++ b/pkgs/by-name/al/alliance/package.nix
@@ -77,5 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; gpl2Plus;
     maintainers = [ ];
     platforms = with lib.platforms; linux;
+    broken = true;
   };
 })
