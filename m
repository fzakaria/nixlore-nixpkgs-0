From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/48] elvish: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:11 +0000
Message-ID: <571819.patch.28d5e4ff93e3@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/28d5e4ff93e33c9136be3e94e01d8c7978885847
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elvish/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/el/elvish/package.nix b/pkgs/by-name/el/elvish/package.nix
index 7b6afc81e4e1..ed910195b6ad 100644
--- a/pkgs/by-name/el/elvish/package.nix
+++ b/pkgs/by-name/el/elvish/package.nix
@@ -26,8 +26,6 @@ buildGoModule (finalAttrs: {
     "-X src.elv.sh/pkg/buildinfo.Version==${finalAttrs.version}"
   ];
 
-  strictDeps = true;
-
   doCheck = false;
 
   passthru = {
