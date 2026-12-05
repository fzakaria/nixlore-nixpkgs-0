From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gum: enable structuredAttrs
Date: Sat, 05 Dec 2026 16:15:15 +0000
Message-ID: <597997.patch.47832f2d1a54@nixpkgs.nixlore.dev>
In-Reply-To: <597997@nixpkgs.nixlore.dev>
References: <597997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597997/commits/47832f2d1a54337ead05bfe263b2ef9af9f8b25d
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gum/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gu/gum/package.nix b/pkgs/by-name/gu/gum/package.nix
index 179ef670f549..b655c6565afb 100644
--- a/pkgs/by-name/gu/gum/package.nix
+++ b/pkgs/by-name/gu/gum/package.nix
@@ -43,6 +43,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/gum completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tasty Bubble Gum for your shell";
     homepage = "https://github.com/charmbracelet/gum";
