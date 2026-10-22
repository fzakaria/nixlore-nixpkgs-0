From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkcert: add enovamaker as maintainer
Date: Thu, 22 Oct 2026 11:53:44 +0000
Message-ID: <577327.patch.bcc1b11096e8@nixpkgs.nixlore.dev>
In-Reply-To: <577327@nixpkgs.nixlore.dev>
References: <577327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577327/commits/bcc1b11096e85868436dc3b3fe6b101ac48a46e9
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkcert has maintainers = [ ] on master. I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/mk/mkcert/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mkcert/package.nix b/pkgs/by-name/mk/mkcert/package.nix
index db33e22a5aaf..718f883ef9aa 100644
--- a/pkgs/by-name/mk/mkcert/package.nix
+++ b/pkgs/by-name/mk/mkcert/package.nix
@@ -30,6 +30,6 @@ buildGoModule (finalAttrs: {
     description = "Simple tool for making locally-trusted development certificates";
     mainProgram = "mkcert";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
   };
 })
