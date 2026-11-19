From: "Nihaal Sangha" <nihaal.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: add powershell completions
Date: Thu, 19 Nov 2026 16:33:44 +0000
Message-ID: <590516.patch.1e117ed9e8e2@nixpkgs.nixlore.dev>
In-Reply-To: <590516@nixpkgs.nixlore.dev>
References: <590516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590516/commits/1e117ed9e8e240540fe862a898e37d70eeb4297c
X-GitHub-Login: nihaals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index c04e6f4bc7e9..1eda04b2a64d 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -191,7 +191,8 @@ buildGo127Module (finalAttrs: {
     installShellCompletion --cmd tailscale \
       --bash <($out/bin/tailscale completion bash) \
       --fish <($out/bin/tailscale completion fish) \
-      --zsh <($out/bin/tailscale completion zsh)
+      --zsh <($out/bin/tailscale completion zsh) \
+      --powershell <($out/bin/tailscale completion powershell)
   '';
 
   passthru.tests =
