From: "Rafael Madriz" <rafa@rafaelmadriz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zk: update homepage link
Date: Fri, 19 Jun 2026 23:03:54 +0000
Message-ID: <533455.patch.f6df17458b8d@nixpkgs.nixlore.dev>
In-Reply-To: <533455@nixpkgs.nixlore.dev>
References: <533455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533455/commits/f6df17458b8d2242654463e39ce38ccbfb41bd00
X-GitHub-Login: rafamadriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zk/zk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zk/zk/package.nix b/pkgs/by-name/zk/zk/package.nix
index 61c851950061..f6376d3c53ff 100644
--- a/pkgs/by-name/zk/zk/package.nix
+++ b/pkgs/by-name/zk/zk/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [ pinpox ];
     license = lib.licenses.gpl3;
     description = "Zettelkasten plain text note-taking assistant";
-    homepage = "https://github.com/mickael-menu/zk";
+    homepage = "https://github.com/zk-org/zk";
     mainProgram = "zk";
   };
 })
