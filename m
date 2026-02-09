From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/51] qucs-s: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:47 +0000
Message-ID: <488870.patch.7ddd90f0aed0@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/7ddd90f0aed0f87b4d817fdad82ae56e3f4f8b83
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qucs-s/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/qucs-s/package.nix b/pkgs/by-name/qu/qucs-s/package.nix
index 2bcc4611adf1..c53546c3ee8a 100644
--- a/pkgs/by-name/qu/qucs-s/package.nix
+++ b/pkgs/by-name/qu/qucs-s/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.makeBinPath kernels)
   ];
 
-  QTDIR = qt6Packages.qtbase.dev;
+  env.QTDIR = qt6Packages.qtbase.dev;
 
   doInstallCheck = true;
   installCheck = ''
