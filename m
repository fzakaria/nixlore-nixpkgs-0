From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/testing: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 06:56:52 +0000
Message-ID: <535511.patch.c11129861a4d@nixpkgs.nixlore.dev>
In-Reply-To: <535511@nixpkgs.nixlore.dev>
References: <535511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535511/commits/c11129861a4d2816f76fe1e277c9a90662186ba5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index f83f268c88b3..6a90990b1829 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -27,7 +27,6 @@ let
     else
       let
         hostToGuest = {
-          "x86_64-darwin" = "x86_64-linux";
           "aarch64-darwin" = "aarch64-linux";
         };
 
