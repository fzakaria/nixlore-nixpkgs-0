From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] edopro: set pname instead of name
Date: Mon, 02 Feb 2026 11:34:15 +0000
Message-ID: <486244.patch.4466a13d1202@nixpkgs.nixlore.dev>
In-Reply-To: <486244@nixpkgs.nixlore.dev>
References: <486244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486244/commits/4466a13d12021d2669b11a71273645aa264b1971
X-GitHub-Login: shaogme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edopro/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
index 8823fdc6d7ae..82218d5097b2 100644
--- a/pkgs/by-name/ed/edopro/package.nix
+++ b/pkgs/by-name/ed/edopro/package.nix
@@ -396,7 +396,7 @@ let
   '';
 in
 symlinkJoin {
-  name = "edopro-application-${deps.edopro-version}";
+  pname = "edopro-application";
   version = deps.edopro-version;
   paths = [
     edopro-script
