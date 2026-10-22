From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] ivpn-service: remove redundant strictDeps
Date: Thu, 22 Oct 2026 22:07:29 +0000
Message-ID: <577550.patch.c7653d4e3ead@nixpkgs.nixlore.dev>
In-Reply-To: <577550@nixpkgs.nixlore.dev>
References: <577550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577550/commits/c7653d4e3ead79b4c0cad6460140a6a18ec0b305
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b540821c1ea1cc00c4e0264c1287d607e808467)
---
 pkgs/by-name/iv/ivpn-service/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index 981f995bab70..2a6699b37630 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -32,7 +32,6 @@ buildGoModule (finalAttrs: {
     hash = "sha256-CQOmVVTegOZVwWjGzSek6BehdJCQ5ddOR6M9seWqZRw=";
   };
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   modRoot = "daemon";
