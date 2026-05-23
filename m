From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] zoom: mark as broken
Date: Sat, 23 May 2026 23:00:57 +0000
Message-ID: <523480.patch.6420294d5435@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/6420294d5435d5f31526d8971a486e98267b8be4
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index 7e7d76e45871..52133e858854 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     mainProgram = "zoom";
+    broken = true;
   };
 })
