From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvz-portable-unwrapped: 0.2.5 -> 0.2.6
Date: Sun, 25 Oct 2026 12:24:38 +0000
Message-ID: <578780.patch.65c988a0a776@nixpkgs.nixlore.dev>
In-Reply-To: <578780@nixpkgs.nixlore.dev>
References: <578780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578780/commits/65c988a0a776aeac60f16e0d94d3783edd4a056e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvz-portable-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
index c134c7bf1c01..696360f3c877 100644
--- a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
+++ b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pvz-portable-unwrapped";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "wszqkzqk";
     repo = "PvZ-Portable";
     tag = finalAttrs.version;
-    hash = "sha256-yHehSXBWjCddjNTCkTkH4a9XOpjBzHoxXJrilFZI0i0=";
+    hash = "sha256-+awx9WZp60TBhpCnAxfn73ZFj/2whPvQcDse1zzB6w0=";
   };
 
   nativeBuildInputs = [
