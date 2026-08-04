From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bottles: fix steam-runtime
Date: Tue, 04 Aug 2026 19:33:11 +0000
Message-ID: <549270.patch.825811dccd80@nixpkgs.nixlore.dev>
In-Reply-To: <549270@nixpkgs.nixlore.dev>
References: <549270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549270/commits/825811dccd80017cca025aff6123b2a4793f6726
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index d6901f6c6d60..b8391ec48998 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -105,6 +105,8 @@ let
         openal
 
         # Steam runtime
+        attr
+        glibc
         libgcrypt
         libgpg-error
         p11-kit
