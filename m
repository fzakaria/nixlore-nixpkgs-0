From: "Joscha Meyer" <joscha@schnipseljagd.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spideroak: 7.5.0 -> 7.5.2
Date: Sun, 01 Feb 2026 20:39:06 +0000
Message-ID: <486024.patch.549dfae91415@nixpkgs.nixlore.dev>
In-Reply-To: <486024@nixpkgs.nixlore.dev>
References: <486024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486024/commits/549dfae91415ae38d77eb7fed1d5f9a76bcfa444
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spideroak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix
index 38fd69606ebc..bb344844ae9b 100644
--- a/pkgs/by-name/sp/spideroak/package.nix
+++ b/pkgs/by-name/sp/spideroak/package.nix
@@ -30,7 +30,7 @@ let
     zlib
   ];
 
-  version = "7.5.0";
+  version = "7.5.2";
 
 in
 stdenv.mkDerivation {
