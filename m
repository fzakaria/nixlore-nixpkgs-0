From: "Eli Saado" <eli5saado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: 5.0.4 -> 5.0.5
Date: Wed, 20 May 2026 22:38:25 +0000
Message-ID: <522407.patch.f8f070025465@nixpkgs.nixlore.dev>
In-Reply-To: <522407@nixpkgs.nixlore.dev>
References: <522407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522407/commits/f8f070025465d29de268eec8b771d8b61f881ac0
X-GitHub-Login: elisaado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index b48d4b388bfa..72145c0f82c4 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "5.0.4";
+  version = "5.0.5";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-NultkpmZ78iLy3NPlNxF+OKS0QQM7QiR5mS9Co7fnQ4=";
+    hash = "sha256-wUT+sjz8LNR+vzNRMq6gr6tgWttP9PMJVb40RQNODe8=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
