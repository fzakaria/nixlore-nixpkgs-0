From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] programs/zsh: update pkgs/by-name/zs/zsh-ai/package.nix
Date: Wed, 14 Oct 2026 19:35:20 +0000
Message-ID: <574117.patch.25549d8d169a@nixpkgs.nixlore.dev>
In-Reply-To: <574117@nixpkgs.nixlore.dev>
References: <574117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574117/commits/25549d8d169a77cfb59fbcaf865f4790b4272ef3
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-ai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-ai/package.nix b/pkgs/by-name/zs/zsh-ai/package.nix
index c7b2818bf6cd..0a4826d3361d 100644
--- a/pkgs/by-name/zs/zsh-ai/package.nix
+++ b/pkgs/by-name/zs/zsh-ai/package.nix
@@ -32,6 +32,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/matheusml/zsh-ai";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with maintainers; [ _2hexed ];
+    maintainers = with lib.maintainers; [ _2hexed ];
   };
 }
