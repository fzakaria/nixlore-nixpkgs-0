From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchutils: 0.1.0-unstable-2021-03-16 -> 0.1.0-unstable-2025-06-23
Date: Tue, 14 Jul 2026 18:09:26 +0000
Message-ID: <541898.patch.0032027b136e@nixpkgs.nixlore.dev>
In-Reply-To: <541898@nixpkgs.nixlore.dev>
References: <541898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541898/commits/0032027b136edcfe5eeefcbee330d4faf1ef00f1
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchutils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/fetchutils/package.nix b/pkgs/by-name/fe/fetchutils/package.nix
index 24738406e8fa..78e500d709f3 100644
--- a/pkgs/by-name/fe/fetchutils/package.nix
+++ b/pkgs/by-name/fe/fetchutils/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fetchutils";
-  version = "0.1.0-unstable-2021-03-16";
+  version = "0.1.0-unstable-2025-06-23";
 
   src = fetchFromGitHub {
     owner = "kiedtl";
     repo = "fetchutils";
-    rev = "882781a297e86f4ad4eaf143e0777fb3e7c69526";
-    sha256 = "sha256-ONrVZC6GBV5v3TeBekW9ybZjDHF3FNyXw1rYknqKRbk=";
+    rev = "462bf40a9b4121bb56b78bc8782a5d67ffefd0a2";
+    hash = "sha256-reJXgEyoMRk+SEcwMXuW5BDB83PqgAbbAsugwYBHwC8=";
   };
 
   nativeBuildInputs = [
