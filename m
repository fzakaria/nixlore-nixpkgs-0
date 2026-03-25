From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd: 0-unstable-2026-01-27 -> 0-unstable-2026-04-19
Date: Wed, 25 Mar 2026 16:29:03 +0000
Message-ID: <503425.patch.3e8f93faa22a@nixpkgs.nixlore.dev>
In-Reply-To: <503425@nixpkgs.nixlore.dev>
References: <503425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503425/commits/3e8f93faa22a2edd37a9399afabb36017967f7fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index 4f15ecb9466a..b331d2084326 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "althttpd";
-  version = "0-unstable-2026-01-27";
+  version = "0-unstable-2026-04-19";
 
   src = fetchfossil {
     url = "https://sqlite.org/althttpd/";
-    rev = "7758535a137da507";
-    hash = "sha256-9yszcoYpbM9/KDn7zpWgDINZF6azkQVxwlOw7BvRo+4=";
+    rev = "964440ac17a9c93f";
+    hash = "sha256-keVrYIFfF52Or9Rzq9ZH6vWLQVMOImrpPEF63B4ps7I=";
   };
 
   buildInputs = [ openssl ];
