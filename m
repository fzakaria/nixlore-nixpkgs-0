From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haruna: 1.9.0 -> 1.9.1
Date: Thu, 19 Nov 2026 01:52:16 +0000
Message-ID: <590195.patch.75ff45dfe497@nixpkgs.nixlore.dev>
In-Reply-To: <590195@nixpkgs.nixlore.dev>
References: <590195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590195/commits/75ff45dfe497afe722af1d51a756382c871bbdcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haruna/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haruna/package.nix b/pkgs/by-name/ha/haruna/package.nix
index 182873ae9ff4..b40e1a1c8835 100644
--- a/pkgs/by-name/ha/haruna/package.nix
+++ b/pkgs/by-name/ha/haruna/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "haruna";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitLab {
     owner = "multimedia";
     repo = "haruna";
     rev = "v${finalAttrs.finalPackage.version}";
-    hash = "sha256-Nnrb9rEh+lAlfws8rNw0MOU6v3STDAG4Nv59WTyz4ZE=";
+    hash = "sha256-tGH9lUrEQfOXwkonvgWEtb5XcUcnT1ujMMrNruBcNdM=";
     domain = "invent.kde.org";
   };
 
