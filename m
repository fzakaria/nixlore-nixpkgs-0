From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbdd: unstable-2025-08-10 -> 0.7.1
Date: Wed, 19 Aug 2026 22:14:39 +0000
Message-ID: <554492.patch.7054755b64c4@nixpkgs.nixlore.dev>
In-Reply-To: <554492@nixpkgs.nixlore.dev>
References: <554492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554492/commits/7054755b64c47a732ff4d47c137fb261280753da
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbdd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kb/kbdd/package.nix b/pkgs/by-name/kb/kbdd/package.nix
index 1142fe4d4376..04d27ed2518b 100644
--- a/pkgs/by-name/kb/kbdd/package.nix
+++ b/pkgs/by-name/kb/kbdd/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "kbdd";
-  version = "unstable-2025-08-10";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "qnikst";
