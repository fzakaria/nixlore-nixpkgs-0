From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ali: fix build
Date: Tue, 10 Feb 2026 09:58:05 +0000
Message-ID: <489025.patch.c97ff762360f@nixpkgs.nixlore.dev>
In-Reply-To: <489025@nixpkgs.nixlore.dev>
References: <489025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489025/commits/c97ff762360f7cf80472e9b45d1075d38312dc6e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/ali/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/ali/package.nix b/pkgs/by-name/al/ali/package.nix
index f1cd3e0c221e..f8d02e50cd15 100644
--- a/pkgs/by-name/al/ali/package.nix
+++ b/pkgs/by-name/al/ali/package.nix
@@ -13,7 +13,7 @@ buildGoModule (finalAttrs: {
     owner = "nakabonne";
     repo = "ali";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iwuvWqDaaf/U8f4KDeq1gs+FlDoC11uDs+l2Z7Npd6M=";
+    hash = "sha256-+nSUDhgQHiia8sOfhUILo1sidxXkwDlTWrmuqd334r4=";
   };
 
   vendorHash = "sha256-pRxkRY0MkQGnNhA/3CtT0ohKAPNx8QeyuD6bcacYHGI=";
