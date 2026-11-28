From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd: 0-unstable-2026-10-29 -> 0-unstable-2026-11-26
Date: Sat, 28 Nov 2026 09:32:53 +0000
Message-ID: <594521.patch.24831bea8fe0@nixpkgs.nixlore.dev>
In-Reply-To: <594521@nixpkgs.nixlore.dev>
References: <594521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594521/commits/24831bea8fe08f67acea7506ec67effac5787ecd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index 557efb94e146..f2769f051938 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "althttpd";
-  version = "0-unstable-2026-10-29";
+  version = "0-unstable-2026-11-26";
 
   src = fetchfossil {
     url = "https://sqlite.org/althttpd/";
-    rev = "eb0de533f4f7f663";
-    hash = "sha256-J2ul+cJ6cfI3tAOHZOPmB7fKdwYoKnjXoadBvZmqZ9s=";
+    rev = "ca3b71c462649835";
+    hash = "sha256-PCnsTKK0GhaKr2xUm4OTsp+nZ2E7iN0NiyWA+WpWGYg=";
   };
 
   buildInputs = [ openssl ];
