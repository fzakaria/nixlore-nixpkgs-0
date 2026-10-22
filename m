From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtubedr: fix hash mismatch
Date: Thu, 22 Oct 2026 20:28:24 +0000
Message-ID: <577523.patch.7d7197845cf2@nixpkgs.nixlore.dev>
In-Reply-To: <577523@nixpkgs.nixlore.dev>
References: <577523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577523/commits/7d7197845cf26afccecf330782a3f7df9817fb21
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtubedr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/youtubedr/package.nix b/pkgs/by-name/yo/youtubedr/package.nix
index cdb3023f698f..4ca409d82166 100644
--- a/pkgs/by-name/yo/youtubedr/package.nix
+++ b/pkgs/by-name/yo/youtubedr/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
     owner = "kkdai";
     repo = "youtube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rkkqLBH4P5DMrbfsZwVgBjnQG1/fHdjVL4mU6amYUxM=";
+    hash = "sha256-Qqsib2VyiWywzSXdmvBmEUDJQkc5JuAIseItekwcYcI";
   };
 
   __structuredAttrs = true;
