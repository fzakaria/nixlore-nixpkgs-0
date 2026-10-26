From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ima-evm-utils: 1.6.2 -> 1.7
Date: Mon, 26 Oct 2026 20:32:57 +0000
Message-ID: <579384.patch.37e97d7dbe81@nixpkgs.nixlore.dev>
In-Reply-To: <579384@nixpkgs.nixlore.dev>
References: <579384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579384/commits/37e97d7dbe81d6dbd028721b3501d11b30b3b244
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/ima-evm-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/ima-evm-utils/package.nix b/pkgs/by-name/im/ima-evm-utils/package.nix
index 20f1289ac7dc..0ed8bbd7da3f 100644
--- a/pkgs/by-name/im/ima-evm-utils/package.nix
+++ b/pkgs/by-name/im/ima-evm-utils/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ima-evm-utils";
-  version = "1.6.2";
+  version = "1.7";
 
   src = fetchFromGitHub {
     owner = "linux-integrity";
     repo = "ima-evm-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vIu12Flc2DiEqUSKAfoUi7Zg6D25pURvlYKEQKHER4I=";
+    hash = "sha256-IAd5tqZjo9G8bZAAxo4nQ7j6kc0aHrTXmaL+LZfJUYM=";
   };
 
   strictDeps = true;
