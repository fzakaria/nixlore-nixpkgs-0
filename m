From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] qolibri: drop obsolete `broken`
Date: Sun, 12 Jul 2026 22:01:57 +0000
Message-ID: <541220.patch.8d69f21b71a7@nixpkgs.nixlore.dev>
In-Reply-To: <541220@nixpkgs.nixlore.dev>
References: <541220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541220/commits/8d69f21b71a7be196becc6f2d0b079db7d1d824e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qolibri/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qo/qolibri/package.nix b/pkgs/by-name/qo/qolibri/package.nix
index 0d8e6088b5ba..b92ab6372e07 100644
--- a/pkgs/by-name/qo/qolibri/package.nix
+++ b/pkgs/by-name/qo/qolibri/package.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.azahi ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64; # Looks like a libcxx version mismatch problem.
     mainProgram = "qolibri";
   };
 }
