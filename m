From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleproxy: 3.5 -> 3.6
Date: Thu, 05 Mar 2026 20:18:09 +0000
Message-ID: <496979.patch.9dbf6699a3f1@nixpkgs.nixlore.dev>
In-Reply-To: <496979@nixpkgs.nixlore.dev>
References: <496979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496979/commits/9dbf6699a3f18a578dd8f3a073f35a64661abb33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simpleproxy/package.nix b/pkgs/by-name/si/simpleproxy/package.nix
index 91fa50f8aa7f..398c6eee7bf3 100644
--- a/pkgs/by-name/si/simpleproxy/package.nix
+++ b/pkgs/by-name/si/simpleproxy/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation rec {
   pname = "simpleproxy";
-  version = "3.5";
+  version = "3.6";
   rev = "v.${version}";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "vzaliva";
     repo = "simpleproxy";
-    sha256 = "1my9g4vp19dikx3fsbii4ichid1bs9b9in46bkg05gbljhj340f6";
+    sha256 = "sha256-O4PncEm8LZaJDN28kwsSvCEewr+k0EAyHMu3U+JYyQQ=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
