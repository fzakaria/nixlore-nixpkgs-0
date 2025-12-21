From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-csp-collector: 0.0.17-unstable-2025-11-24 -> 0.0.16
Date: Sun, 21 Dec 2025 02:12:00 +0000
Message-ID: <472856.patch.7193374db497@nixpkgs.nixlore.dev>
In-Reply-To: <472856@nixpkgs.nixlore.dev>
References: <472856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472856/commits/7193374db497589a0c8136d1d6d7937e368bc3bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-csp-collector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-csp-collector/package.nix b/pkgs/by-name/go/go-csp-collector/package.nix
index 8ca56da69489..c14787db7c83 100644
--- a/pkgs/by-name/go/go-csp-collector/package.nix
+++ b/pkgs/by-name/go/go-csp-collector/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-csp-collector";
-  version = "0.0.17-unstable-2025-11-24";
+  version = "0.0.16";
 
   src = fetchFromGitHub {
     owner = "jacobbednarz";
