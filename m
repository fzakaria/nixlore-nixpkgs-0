From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-csp-collector: 0.0.16-unstable-2025-10-10 -> 0.0.16
Date: Tue, 18 Nov 2025 08:41:04 +0000
Message-ID: <462827.patch.4d2ccca5625e@nixpkgs.nixlore.dev>
In-Reply-To: <462827@nixpkgs.nixlore.dev>
References: <462827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462827/commits/4d2ccca5625eb56d5ac0a8e6f9c2bd91cd244e4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-csp-collector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-csp-collector/package.nix b/pkgs/by-name/go/go-csp-collector/package.nix
index c8437b2b122b..18a7458594d9 100644
--- a/pkgs/by-name/go/go-csp-collector/package.nix
+++ b/pkgs/by-name/go/go-csp-collector/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-csp-collector";
-  version = "0.0.16-unstable-2025-10-10";
+  version = "0.0.16";
 
   src = fetchFromGitHub {
     owner = "jacobbednarz";
