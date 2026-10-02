From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable: 1.17.0-unstable-2026-09-23 -> 1.17.0-unstable-2026-10-02
Date: Fri, 02 Oct 2026 13:51:55 +0000
Message-ID: <569459.patch.a654378265b0@nixpkgs.nixlore.dev>
In-Reply-To: <569459@nixpkgs.nixlore.dev>
References: <569459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569459/commits/a654378265b0ee642fe01173a553a3cecfda1a0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index d79aafca72cf..dadf1892eaed 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -12,13 +12,13 @@ in
 renode.overrideAttrs (
   finalAttrs: old: {
     pname = "renode-unstable";
-    version = "1.17.0-unstable-2026-09-23";
+    version = "1.17.0-unstable-2026-10-02";
 
     src = fetchFromGitHub {
       owner = "renode";
       repo = "renode";
-      rev = "c69f1a823e565d8f713ad669e48cc1e2ae7a2680";
-      hash = "sha256-la+xH6a0sJPIPdqGQwPAH9TyW/NAo/CU3B0lyTrmlL0=";
+      rev = "b039ed10ea66198afd6f68f2ec5a041e76e5e1dc";
+      hash = "sha256-ico2g1YOPfM0wdKosUf1ul+u8JBA+N8qFHij57cmS34=";
       fetchSubmodules = true;
     };
 
