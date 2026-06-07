From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libressl: set structuredAttrs to true
Date: Sun, 07 Jun 2026 16:51:45 +0000
Message-ID: <529196.patch.c6e321b929c4@nixpkgs.nixlore.dev>
In-Reply-To: <529196@nixpkgs.nixlore.dev>
References: <529196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529196/commits/c6e321b929c49673cf6ffc25c5b61a62a551f043
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libressl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 87c6b4aa098e..9f39e58d1c1a 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -29,6 +29,7 @@ let
       };
 
       strictDeps = true;
+      __structuredAttrs = true;
 
       nativeBuildInputs = [ cmake ];
 
