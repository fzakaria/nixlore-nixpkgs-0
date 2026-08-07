From: "nasso" <git@nasso.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sfml_2: allow darwin platforms
Date: Fri, 07 Aug 2026 22:15:38 +0000
Message-ID: <550322.patch.cc20270f1b99@nixpkgs.nixlore.dev>
In-Reply-To: <550322@nixpkgs.nixlore.dev>
References: <550322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550322/commits/cc20270f1b9950c1b54d79f62b804190624516b3
X-GitHub-Login: nasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfml_2/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/sf/sfml_2/package.nix b/pkgs/by-name/sf/sfml_2/package.nix
index d03771f27d6a..fa60a4821ac4 100644
--- a/pkgs/by-name/sf/sfml_2/package.nix
+++ b/pkgs/by-name/sf/sfml_2/package.nix
@@ -67,9 +67,5 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
-    badPlatforms = [
-      # error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 })
