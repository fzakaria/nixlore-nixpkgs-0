From: "n3oney" <neo@neoney.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unl0kr: fix wrong package added to initrd
Date: Sun, 18 Jan 2026 20:10:38 +0000
Message-ID: <481418.patch.4115b90d62cb@nixpkgs.nixlore.dev>
In-Reply-To: <481418@nixpkgs.nixlore.dev>
References: <481418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481418/commits/4115b90d62cb24a5a4837a68bfd12ea6064fc013
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/unl0kr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
index c51b40325cfd..cfeef48d2fd4 100644
--- a/nixos/modules/system/boot/unl0kr.nix
+++ b/nixos/modules/system/boot/unl0kr.nix
@@ -94,7 +94,7 @@ in
       ];
 
       packages = [
-        pkgs.buffybox
+        cfg.package
       ];
 
       paths.unl0kr-agent.wantedBy = [ "local-fs-pre.target" ];
