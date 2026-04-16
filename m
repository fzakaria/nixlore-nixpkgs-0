From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hickory-dns: add adamcstephens as maintainer
Date: Thu, 16 Apr 2026 16:01:46 +0000
Message-ID: <510644.patch.5a0cd94073e8@nixpkgs.nixlore.dev>
In-Reply-To: <510644@nixpkgs.nixlore.dev>
References: <510644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510644/commits/5a0cd94073e82d289abf47bedd98c275c6559602
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 22fdefdca7fa..7bbad4aeb88c 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -38,7 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Rust based DNS client, server, and resolver";
     homepage = "https://hickory-dns.org/";
     changelog = "https://github.com/hickory-dns/hickory-dns/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ colinsane ];
+    maintainers = with lib.maintainers; [
+      adamcstephens
+      colinsane
+    ];
     platforms = lib.platforms.linux;
     license = with lib.licenses; [
       asl20
