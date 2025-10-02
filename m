From: "joyfulcat" <matyias13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] minor fix
Date: Thu, 02 Oct 2025 23:43:33 +0000
Message-ID: <448095.patch.6de98e7ae993@nixpkgs.nixlore.dev>
In-Reply-To: <448095@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095/commits/6de98e7ae99358732cdf21ab0207e0bf6ff3dc0f
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waterfox/default.nix b/pkgs/by-name/wa/waterfox/default.nix
index e4b8988a215f..f7677d5bf944 100644
--- a/pkgs/by-name/wa/waterfox/default.nix
+++ b/pkgs/by-name/wa/waterfox/default.nix
@@ -203,7 +203,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mpl20;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
-      # your name here
+      joyfulcat
     ];
   };
 })
