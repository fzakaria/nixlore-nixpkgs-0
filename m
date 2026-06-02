From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost-sml: 1.1.13 -> 1.2.0
Date: Tue, 02 Jun 2026 00:33:58 +0000
Message-ID: <526940.patch.8337b8db6ed7@nixpkgs.nixlore.dev>
In-Reply-To: <526940@nixpkgs.nixlore.dev>
References: <526940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526940/commits/8337b8db6ed7b937842d711da845ed9bbce7ade8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boost-sml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boost-sml/package.nix b/pkgs/by-name/bo/boost-sml/package.nix
index 2aa88070e2b8..e81743e03d74 100644
--- a/pkgs/by-name/bo/boost-sml/package.nix
+++ b/pkgs/by-name/bo/boost-sml/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "boost-sml";
-  version = "1.1.13";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "boost-ext";
     repo = "sml";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VgJl09kCRCXBF/IraVbAVowrrMJH0NFcblQAKVQwl6w=";
+    hash = "sha256-cQRLBqe5TudtISko309mF9Qx7r5Q8L2Z9myvvYyh8NY=";
   };
 
   buildInputs = [ boost ];
