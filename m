From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fishPlugins.fzf-fish: remove euxane from its maintainers
Date: Sat, 28 Nov 2026 22:33:12 +0000
Message-ID: <594756.patch.7f92ced9692b@nixpkgs.nixlore.dev>
In-Reply-To: <594756@nixpkgs.nixlore.dev>
References: <594756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594756/commits/7f92ced9692b39c02ab1946fc1ff2c0d5005f478
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ee96c9494808e6712e64a17be8806602f112a2e)
---
 pkgs/shells/fish/plugins/fzf-fish.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/fzf-fish.nix b/pkgs/shells/fish/plugins/fzf-fish.nix
index e5b6c9d7355f..0ff1e84d1fb8 100644
--- a/pkgs/shells/fish/plugins/fzf-fish.nix
+++ b/pkgs/shells/fish/plugins/fzf-fish.nix
@@ -63,7 +63,6 @@ buildFishPlugin (finalAttrs: {
     changelog = "https://github.com/PatrickF1/fzf.fish/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      euxane
       natsukium
     ];
     broken = stdenv.hostPlatform.isDarwin;
