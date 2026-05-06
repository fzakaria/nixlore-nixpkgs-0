From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bat-extras.core: 2024.08.24-unstable-2025-02-22 -> 0-unstable-2025-02-22
Date: Wed, 06 May 2026 17:26:01 +0000
Message-ID: <517378.patch.b081deb59f4e@nixpkgs.nixlore.dev>
In-Reply-To: <517378@nixpkgs.nixlore.dev>
References: <517378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517378/commits/b081deb59f4e4a3a7743514d956872d22e61da7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bat-extras/modules/core.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/bat-extras/modules/core.nix b/pkgs/tools/misc/bat-extras/modules/core.nix
index 30de45679491..a1f20e19fd87 100644
--- a/pkgs/tools/misc/bat-extras/modules/core.nix
+++ b/pkgs/tools/misc/bat-extras/modules/core.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation {
   pname = "bat-extras";
-  version = "2024.08.24-unstable-2025-02-22";
+  version = "0-unstable-2025-02-22";
 
   src = fetchFromGitHub {
     owner = "eth-p";
