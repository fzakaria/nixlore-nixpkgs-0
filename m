From: "Red Davies" <red@infect.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponyc: Correct meta.homepage to correct domain
Date: Sat, 13 Dec 2025 03:15:54 +0000
Message-ID: <470337.patch.e2588995a35f@nixpkgs.nixlore.dev>
In-Reply-To: <470337@nixpkgs.nixlore.dev>
References: <470337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470337/commits/e2588995a35f67f70314fc3153b8a53194f347c0
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main domain for the ponylang project moved from ponylang.org
to ponylang.io in March 2019.

cite: https://github.com/ponylang/ponylang-website/pull/412

The domain is a redirect, which is why it hasn't been noticed
before, but the meta-data in nixpkgs should reflect the domain
owned by the Pony Project.
---
 pkgs/by-name/po/ponyc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
index 38df1c5e43ba..49c19e648e6a 100644
--- a/pkgs/by-name/po/ponyc/package.nix
+++ b/pkgs/by-name/po/ponyc/package.nix
@@ -164,7 +164,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Pony is an Object-oriented, actor-model, capabilities-secure, high performance programming language";
-    homepage = "https://www.ponylang.org";
+    homepage = "https://www.ponylang.io";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
       kamilchm
