From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] etlegacy: 2.84.0 -> 2.85.0
Date: Mon, 24 Aug 2026 10:11:18 +0000
Message-ID: <556027.patch.f6d7a3404268@nixpkgs.nixlore.dev>
In-Reply-To: <556027@nixpkgs.nixlore.dev>
References: <556027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556027/commits/f6d7a34042686fb93ebaf182df55ffc09456d635
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etlegacy/package.nix b/pkgs/by-name/et/etlegacy/package.nix
index 28d3f0aff364..e4f3daf27a00 100644
--- a/pkgs/by-name/et/etlegacy/package.nix
+++ b/pkgs/by-name/et/etlegacy/package.nix
@@ -20,7 +20,7 @@ let
 in
 symlinkJoin {
   pname = "etlegacy";
-  version = "2.84.0";
+  version = "2.85.0";
 
   paths = [
     etlegacy-assets
