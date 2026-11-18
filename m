From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvz-portable-unwrapped: 0.2.6 -> 0.2.7
Date: Wed, 18 Nov 2026 09:08:39 +0000
Message-ID: <589829.patch.3c1e32ee48e5@nixpkgs.nixlore.dev>
In-Reply-To: <589829@nixpkgs.nixlore.dev>
References: <589829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589829/commits/3c1e32ee48e5ff8bb21ac145e50ed0596acd46bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvz-portable-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
index 696360f3c877..26821c78055a 100644
--- a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
+++ b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pvz-portable-unwrapped";
-  version = "0.2.6";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "wszqkzqk";
     repo = "PvZ-Portable";
     tag = finalAttrs.version;
-    hash = "sha256-+awx9WZp60TBhpCnAxfn73ZFj/2whPvQcDse1zzB6w0=";
+    hash = "sha256-qEKAFk21nScV/J1gzQ7no/NqhCK1lZOI6iSuHxvvzt4=";
   };
 
   nativeBuildInputs = [
