From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/48] galene-ldap: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:16 +0000
Message-ID: <571819.patch.f202387b8ceb@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/f202387b8ceb0ddbfea3c4860938cc1adb1749a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene-ldap/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ga/galene-ldap/package.nix b/pkgs/by-name/ga/galene-ldap/package.nix
index c8ddd14b150d..1a6d9c57de11 100644
--- a/pkgs/by-name/ga/galene-ldap/package.nix
+++ b/pkgs/by-name/ga/galene-ldap/package.nix
@@ -23,8 +23,6 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-i/pWXgcd01PgH1Q+WEm0gP1leTFBhqGxVGnl6c+J1aQ=";
 
-  strictDeps = true;
-
   ldflags = [
     "-s"
     "-w"
