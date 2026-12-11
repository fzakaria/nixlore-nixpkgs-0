From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-wanxiang: 18.2.1 -> 18.2.4
Date: Fri, 11 Dec 2026 09:04:01 +0000
Message-ID: <600689.patch.22e79e307702@nixpkgs.nixlore.dev>
In-Reply-To: <600689@nixpkgs.nixlore.dev>
References: <600689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600689/commits/22e79e307702dc981639feb156750e8db2a84693
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211090401.9aes1RxMRW90W8H7UMeQ05WqMelOdjrQDD5BIia6dks@z>

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index eea4df9f8757..b1982c9a4c19 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rime-wanxiang";
-  version = "18.2.1";
+  version = "18.2.4";
 
   src = fetchFromGitHub {
     owner = "amzxyz";
     repo = "rime-wanxiang";
     tag = "v" + finalAttrs.version;
-    hash = "sha256-oglafgPTzNeY8LD6x5iiVO8ii3ZlQtjycECx2MFzrpU=";
+    hash = "sha256-HFtGqkCpMKOYXCDWrf3HoOr41GZboewzDsYYGtr4NkI=";
   };
 
   installPhase = ''
