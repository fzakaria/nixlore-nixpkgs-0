From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mods: enable structuredAttrs
Date: Sat, 05 Dec 2026 19:20:04 +0000
Message-ID: <598065.patch.ef1ddb7c6e97@nixpkgs.nixlore.dev>
In-Reply-To: <598065@nixpkgs.nixlore.dev>
References: <598065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598065/commits/ef1ddb7c6e97ff9218683ffd545962866412b996
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mods/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/mods/package.nix b/pkgs/by-name/mo/mods/package.nix
index de00eade248d..ffd4ec80b95f 100644
--- a/pkgs/by-name/mo/mods/package.nix
+++ b/pkgs/by-name/mo/mods/package.nix
@@ -70,6 +70,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/mods completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "AI on the command line";
     homepage = "https://github.com/charmbracelet/mods";
