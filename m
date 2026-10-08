From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/48] tfctl: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:40 +0000
Message-ID: <571819.patch.39ef20de5dd1@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/39ef20de5dd1b3d75be25dc78633ed4ed85c786f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfctl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
index 245d2b93954a..6e259b0df01f 100644
--- a/pkgs/by-name/tf/tfctl/package.nix
+++ b/pkgs/by-name/tf/tfctl/package.nix
@@ -42,7 +42,6 @@ buildGoModule (finalAttrs: {
     installShellCompletion tfctl.{bash,zsh,fish}
   '';
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   meta = {
