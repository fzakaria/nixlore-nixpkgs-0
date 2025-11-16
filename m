From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nvi: add suominen and aleksana as maintainers
Date: Sun, 16 Nov 2025 12:20:28 +0000
Message-ID: <462214.patch.92a65c64f80e@nixpkgs.nixlore.dev>
In-Reply-To: <462214@nixpkgs.nixlore.dev>
References: <462214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462214/commits/92a65c64f80ebb18f7da24ba3a403f5709344ef2
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
index c855c6e0cc17..202c304039a9 100644
--- a/pkgs/by-name/nv/nvi/package.nix
+++ b/pkgs/by-name/nv/nvi/package.nix
@@ -49,6 +49,10 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     mainProgram = "vi";
+    maintainers = with lib.maintainers; [
+      suominen
+      aleksana
+    ];
     broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/nvi.x86_64-darwin
   };
 }
