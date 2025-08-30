From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curlie: update homepage
Date: Sat, 30 Aug 2025 13:25:38 +0000
Message-ID: <438620.patch.0630858137b0@nixpkgs.nixlore.dev>
In-Reply-To: <438620@nixpkgs.nixlore.dev>
References: <438620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438620/commits/0630858137b02f98b7eb857b1465c64b327e6b4b
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlie/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curlie/package.nix b/pkgs/by-name/cu/curlie/package.nix
index 0d26874856cd..48e5c64ce826 100644
--- a/pkgs/by-name/cu/curlie/package.nix
+++ b/pkgs/by-name/cu/curlie/package.nix
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Frontend to curl that adds the ease of use of httpie, without compromising on features and performance";
-    homepage = "https://curlie.io/";
+    homepage = "https://rs.github.io/curlie/";
     maintainers = with lib.maintainers; [ ma27 ];
     license = lib.licenses.mit;
     mainProgram = "curlie";
