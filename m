From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brise: 0-unstable-2016-12-02 -> brise-0.38
Date: Tue, 25 Aug 2026 19:33:30 +0000
Message-ID: <556501.patch.a7135707fda7@nixpkgs.nixlore.dev>
In-Reply-To: <556501@nixpkgs.nixlore.dev>
References: <556501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556501/commits/a7135707fda79e00722c909f4095cc4e0a47e927
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brise/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brise/package.nix b/pkgs/by-name/br/brise/package.nix
index 1d402e244731..b7c45a506372 100644
--- a/pkgs/by-name/br/brise/package.nix
+++ b/pkgs/by-name/br/brise/package.nix
@@ -8,7 +8,7 @@
 stdenv.mkDerivation {
   # TODO deprecate in favor of "plum" (https://github.com/rime/plum)
   pname = "brise";
-  version = "0-unstable-2016-12-02";
+  version = "brise-0.38";
 
   src = fetchFromGitHub {
     owner = "rime";
