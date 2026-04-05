From: "GGG" <github@ggg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] curl-impersonate: drop GGG as maintainer
Date: Sun, 05 Apr 2026 20:25:15 +0000
Message-ID: <507056.patch.67c10b49ab7d@nixpkgs.nixlore.dev>
In-Reply-To: <507056@nixpkgs.nixlore.dev>
References: <507056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507056/commits/67c10b49ab7d17ddd0af7f7a50ef2cd877ebfbe0
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curl-impersonate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index f5282fbcb896..e97ae1a40940 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -211,7 +211,7 @@ stdenv.mkDerivation rec {
       curl
       mit
     ];
-    maintainers = with lib.maintainers; [ ggg ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "curl-impersonate";
   };
