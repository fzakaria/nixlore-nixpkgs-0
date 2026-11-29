From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sjasmplus: 1.24.0 -> 1.24.1
Date: Sun, 29 Nov 2026 11:45:52 +0000
Message-ID: <594995.patch.f415d384eff2@nixpkgs.nixlore.dev>
In-Reply-To: <594995@nixpkgs.nixlore.dev>
References: <594995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594995/commits/f415d384eff2f97666e325a6a1cdf089cdb774e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjasmplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sj/sjasmplus/package.nix b/pkgs/by-name/sj/sjasmplus/package.nix
index 1024f581d09a..ed85b8df791d 100644
--- a/pkgs/by-name/sj/sjasmplus/package.nix
+++ b/pkgs/by-name/sj/sjasmplus/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sjasmplus";
-  version = "1.24.0";
+  version = "1.24.1";
 
   src = fetchFromGitHub {
     owner = "z00m128";
     repo = "sjasmplus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G/njWxZ/W8flkWO9s5mFvob0p8zb5ruzPEThomQInek=";
+    hash = "sha256-xJzl9AbL9UEajiBg8k48GDBpBUoe9SRluTp7hBRz6Tw=";
   };
 
   buildInputs = [ luabridge ];
