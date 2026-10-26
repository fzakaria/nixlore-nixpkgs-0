From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: recommend channel tarballs in x86_64 darwin deprecation notice
Date: Mon, 26 Oct 2026 21:17:39 +0000
Message-ID: <579397.patch.60a2444b05d0@nixpkgs.nixlore.dev>
In-Reply-To: <579397@nixpkgs.nixlore.dev>
References: <579397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579397/commits/60a2444b05d0a9fef53213a6b1db1f4cd719a10c
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index c00efe313abd..9889fb17d6f6 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -96,7 +96,7 @@ let
     If you use flakes, switch your flake input:
 
         inputs.nixpkgs = {
-          url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
+          url = "https://channels.nixos.org/nixpkgs-26.05-darwin/nixexprs.tar.zst";
         };
 
     See the release notes for more information and alternatives:
