From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] act: add miniharinn as a maintainer
Date: Fri, 27 Mar 2026 11:39:36 +0000
Message-ID: <504069.patch.7c088266a984@nixpkgs.nixlore.dev>
In-Reply-To: <504069@nixpkgs.nixlore.dev>
References: <504069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504069/commits/7c088266a984d0a1fd0136cf7cef0bdb6c6c2988
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/act/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index 064f85898d29..bc0723afe5e2 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -43,6 +43,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       kashw2
+      miniharinn
     ];
   };
 })
