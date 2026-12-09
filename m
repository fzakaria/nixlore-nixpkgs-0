From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprdynamicmonitors: enable structuredAttrs
Date: Wed, 09 Dec 2026 17:32:27 +0000
Message-ID: <599940.patch.5d89d55c04c2@nixpkgs.nixlore.dev>
In-Reply-To: <599940@nixpkgs.nixlore.dev>
References: <599940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599940/commits/5d89d55c04c277266d8579683c554cb098983443
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprdynamicmonitors/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hy/hyprdynamicmonitors/package.nix b/pkgs/by-name/hy/hyprdynamicmonitors/package.nix
index f6f30cfc5010..4031aa14ec15 100644
--- a/pkgs/by-name/hy/hyprdynamicmonitors/package.nix
+++ b/pkgs/by-name/hy/hyprdynamicmonitors/package.nix
@@ -37,6 +37,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/hyprdynamicmonitors completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Dynamic monitor configuration for Hyprland";
     homepage = "https://github.com/fiffeek/hyprdynamicmonitors";
