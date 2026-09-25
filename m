From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] pry: fix homepage
Date: Fri, 25 Sep 2026 22:34:00 +0000
Message-ID: <566990.patch.6e74a65e6e43@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/6e74a65e6e43bebbf5ae029ce145e10c80052187
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pry/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pry/package.nix b/pkgs/by-name/pr/pry/package.nix
index 357a8ef0c434..38671b241790 100644
--- a/pkgs/by-name/pr/pry/package.nix
+++ b/pkgs/by-name/pr/pry/package.nix
@@ -13,7 +13,7 @@ bundlerApp {
 
   meta = {
     description = "Ruby runtime developer console and IRB alternative";
-    homepage = "https://pryrepl.org";
+    homepage = "https://pry.github.io/";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.tckmn ];
     platforms = lib.platforms.unix;
