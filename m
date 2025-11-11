From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-csp-collector: 0.0.16-unstable-2025-10-10 -> 0.0.16
Date: Tue, 11 Nov 2025 10:31:26 +0000
Message-ID: <460630.patch.972d8a84a427@nixpkgs.nixlore.dev>
In-Reply-To: <460630@nixpkgs.nixlore.dev>
References: <460630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460630/commits/972d8a84a427d12ee70b730d790805dca73e1d9c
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
