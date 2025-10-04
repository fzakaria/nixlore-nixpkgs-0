From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] twurl: make use of lib.licenses
Date: Sat, 04 Oct 2025 14:58:31 +0000
Message-ID: <448555.patch.1ca228b119e5@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/1ca228b119e5732cee41a9058929da295320c9bf
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twurl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tw/twurl/package.nix b/pkgs/by-name/tw/twurl/package.nix
index 2587d6f0b2c0..dbaa518bd2cf 100644
--- a/pkgs/by-name/tw/twurl/package.nix
+++ b/pkgs/by-name/tw/twurl/package.nix
@@ -14,7 +14,7 @@ bundlerApp {
   meta = with lib; {
     description = "OAuth-enabled curl for the Twitter API";
     homepage = "https://github.com/twitter/twurl";
-    license = "MIT";
+    license = lib.licenses.mit;
     maintainers = with maintainers; [ brecht ];
     platforms = platforms.unix;
     mainProgram = "twurl";
