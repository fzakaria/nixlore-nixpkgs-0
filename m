From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iina: 1.5.0 -> 1.5.2
Date: Wed, 02 Dec 2026 18:55:00 +0000
Message-ID: <596760.patch.568232d7a23d@nixpkgs.nixlore.dev>
In-Reply-To: <596760@nixpkgs.nixlore.dev>
References: <596760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596760/commits/568232d7a23ddebd8bac24b9ad1549f5b7fbe58a
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iina/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 127d0bf3de54..0b2b777648de 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "iina";
-  version = "1.5.0";
+  version = "1.5.2";
 
   src = fetchurl {
     url = "https://github.com/iina/iina/releases/download/v${finalAttrs.version}/IINA.v${finalAttrs.version}.dmg";
-    hash = "sha256-j61QR5sQ4JZFBTRXzsRr1T0FTO0iQs/mj3RYZzWiDcc=";
+    hash = "sha256-WfcsDOPXD5Kc7U5DQxJHBdtV+yqhrPRtfI3R5bcTSxc=";
   };
 
   nativeBuildInputs = [ undmg ];
