From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] pcre: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:42 +0000
Message-ID: <568700.patch.b9b391f1e0e0@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/b9b391f1e0e0d8de97d7c39425a15bd8ec788b18
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcre/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pc/pcre/package.nix b/pkgs/by-name/pc/pcre/package.nix
index a341256205eb..0ae0b501d5c3 100644
--- a/pkgs/by-name/pc/pcre/package.nix
+++ b/pkgs/by-name/pc/pcre/package.nix
@@ -97,5 +97,6 @@ stdenv.mkDerivation rec {
       "libpcre"
       "libpcreposix"
     ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "pcre" version;
   };
 }
