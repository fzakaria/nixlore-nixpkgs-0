From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] dht: 0.27-unstable -> 0.27-unstable-2025-05-01
Date: Sun, 21 Sep 2025 05:31:24 +0000
Message-ID: <444862.patch.409561c736d6@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/409561c736d6bb907318129221f04bf9f83125a2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were already technically tracking unstable here,
so just update to the latest commit which includes
a cmake 4 fix.
---
 pkgs/by-name/dh/dht/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dh/dht/package.nix b/pkgs/by-name/dh/dht/package.nix
index e8df700e31e8..821131430596 100644
--- a/pkgs/by-name/dh/dht/package.nix
+++ b/pkgs/by-name/dh/dht/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation {
   pname = "dht";
-  version = "0.27";
+  version = "0.27-unstable-2025-05-01";
 
   src = fetchFromGitHub {
     # Use transmission fork from post-0.27-transmission branch
     owner = "transmission";
     repo = "dht";
-    rev = "015585510e402a057ec17142711ba2b568b5fd62";
-    sha256 = "m4utcxqE3Mn5L4IQ9UfuJXj2KkXXnqKBGqh7kHHGMJQ=";
+    rev = "38c9f261d9b58b76b9eaf85f84ec1b35151a1eac";
+    hash = "sha256-Y6CQhHnXS0YiL9K2VQtHeksuqgqYj7yvGYQr5nVC+yc=";
   };
 
   nativeBuildInputs = [ cmake ];
