From: "Mohammed" <88824957+m7medVision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] chore: remove subPackages
Date: Fri, 30 Jan 2026 15:32:26 +0000
Message-ID: <485372.patch.bf11ee597009@nixpkgs.nixlore.dev>
In-Reply-To: <485372@nixpkgs.nixlore.dev>
References: <485372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485372/commits/bf11ee597009371370008126e24532ace10eb706
X-GitHub-Login: m7medVision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bot_wxt1221 <3264117476@qq.com>
---
 pkgs/by-name/la/lazycommit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
index 0b2527e7f3c8..bc06056e8de5 100644
--- a/pkgs/by-name/la/lazycommit/package.nix
+++ b/pkgs/by-name/la/lazycommit/package.nix
@@ -16,7 +16,6 @@ buildGoModule rec {
   };
 
   vendorHash = "sha256-4OPCUWXxsAnzxsqZPHhjvhxQQf5Knm7nGqrdjH4I4YY=";
-  subPackages = [ "." ];
 
   ldflags = [
     "-X main.version=${version}"
