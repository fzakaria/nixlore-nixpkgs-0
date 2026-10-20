From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsrouter: 0-unstable-2026-09-22 -> 0-unstable-2026-05-15
Date: Tue, 20 Oct 2026 12:53:12 +0000
Message-ID: <576388.patch.08238afde966@nixpkgs.nixlore.dev>
In-Reply-To: <576388@nixpkgs.nixlore.dev>
References: <576388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576388/commits/08238afde966cdac0a80c65298519e9ea5f780ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsrouter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlsrouter/package.nix b/pkgs/by-name/tl/tlsrouter/package.nix
index 72bde606d21b..351d2db1b271 100644
--- a/pkgs/by-name/tl/tlsrouter/package.nix
+++ b/pkgs/by-name/tl/tlsrouter/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "tlsrouter";
-  version = "0-unstable-2026-09-22";
+  version = "0-unstable-2026-05-15";
 
   src = fetchFromGitHub {
     owner = "inetaf";
