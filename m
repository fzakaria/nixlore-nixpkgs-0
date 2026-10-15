From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-wanxiang: 18.0.16 -> 18.1.2
Date: Thu, 15 Oct 2026 07:25:35 +0000
Message-ID: <574316.patch.0aa35184e1aa@nixpkgs.nixlore.dev>
In-Reply-To: <574316@nixpkgs.nixlore.dev>
References: <574316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574316/commits/0aa35184e1aacc8f0a26f1e8618320c43f8a0412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index afa336563122..20c96ce94f85 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rime-wanxiang";
-  version = "18.0.16";
+  version = "18.1.2";
 
   src = fetchFromGitHub {
     owner = "amzxyz";
     repo = "rime-wanxiang";
     tag = "v" + finalAttrs.version;
-    hash = "sha256-hVKR9ZY53GLn+nVPBzo8gNwYZHGcpu4XU4jUjbW0Ybs=";
+    hash = "sha256-J1Tq9moxZ/qAVxBUoP0Yk5Pj/VaHCTtlHWXZ/NMlyjY=";
   };
 
   installPhase = ''
