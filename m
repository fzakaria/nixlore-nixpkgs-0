From: "Oli" <oli@olillin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: add olillin as maintainer
Date: Wed, 14 Jan 2026 03:58:12 +0000
Message-ID: <479926.patch.c03e9b1efe64@nixpkgs.nixlore.dev>
In-Reply-To: <479926@nixpkgs.nixlore.dev>
References: <479926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479926/commits/c03e9b1efe6422b6c7c028675d6feef8820c29ba
X-GitHub-Login: olillin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-posh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index 6b53349e9ea1..26e1f8a5fcf4 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -53,6 +53,7 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       lucperkins
+      olillin
     ];
   };
 }
