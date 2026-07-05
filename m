From: "Gid van der Ven" <ggv@veo.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-policy-agent: add gid-commit as maintainer
Date: Sun, 05 Jul 2026 09:07:06 +0000
Message-ID: <538618.patch.9f7faa473c78@nixpkgs.nixlore.dev>
In-Reply-To: <538618@nixpkgs.nixlore.dev>
References: <538618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538618/commits/9f7faa473c784a17af167c2ad6935ad8c4ea56b2
X-GitHub-Login: gid-commit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-policy-agent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 13e3b8758f3b..afb6f43d3854 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -131,6 +131,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       lewo
       jk
+      gid-commit
     ];
   };
 })
