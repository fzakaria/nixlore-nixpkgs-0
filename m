From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd: 0-unstable-2026-10-22 -> 0-unstable-2026-10-29
Date: Wed, 04 Nov 2026 16:58:08 +0000
Message-ID: <583234.patch.0892e7c12cec@nixpkgs.nixlore.dev>
In-Reply-To: <583234@nixpkgs.nixlore.dev>
References: <583234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583234/commits/0892e7c12cec43ee72ccfb985b0b4c5e6e3c66a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index 63fb30222089..557efb94e146 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "althttpd";
-  version = "0-unstable-2026-10-22";
+  version = "0-unstable-2026-10-29";
 
   src = fetchfossil {
     url = "https://sqlite.org/althttpd/";
-    rev = "0912eae49b4f7fcf";
-    hash = "sha256-KnSHSFvD1qI4UF1jYPyX5/2QsqnQs4RP+W2T9PviImM=";
+    rev = "eb0de533f4f7f663";
+    hash = "sha256-J2ul+cJ6cfI3tAOHZOPmB7fKdwYoKnjXoadBvZmqZ9s=";
   };
 
   buildInputs = [ openssl ];
