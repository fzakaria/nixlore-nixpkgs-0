From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _9base: use __structuredAttrs
Date: Fri, 21 Aug 2026 09:44:03 +0000
Message-ID: <554997.patch.037d0c0b6a5e@nixpkgs.nixlore.dev>
In-Reply-To: <554997@nixpkgs.nixlore.dev>
References: <554997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554997/commits/037d0c0b6a5e76efdaa2dad769c08e213f848029
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9base/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/_9/_9base/package.nix b/pkgs/by-name/_9/_9base/package.nix
index 286e9392c1b5..fdd517414828 100644
--- a/pkgs/by-name/_9/_9base/package.nix
+++ b/pkgs/by-name/_9/_9base/package.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation {
   pname = "9base";
   version = "6-unstable-2019-09-13";
 
+  __structuredAttrs = true;
+
   src = fetchgit {
     url = "https://git.suckless.org/9base";
     rev = "63916da7bd6d73d9a405ce83fc4ca34845667cce";
