From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] stdenv: add meta.generated
Date: Sun, 26 Apr 2026 22:56:37 +0000
Message-ID: <513810.patch.ff3414e06af6@nixpkgs.nixlore.dev>
In-Reply-To: <513810@nixpkgs.nixlore.dev>
References: <513810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513810/commits/ff3414e06af6e8133fc19a9e0b12bbfbfa76ec0c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index e651e012d34e..05a2028e1019 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -379,6 +379,7 @@ let
       teamsPosition = any;
 
       identifiers = attrs;
+      generated = bool;
     };
 
   metaInvalid = if config.checkMeta then meta: !metaType.verify meta else meta: false;
