From: "David Dymko" <dymkod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kubebuilder: add ddymko as maintainer
Date: Fri, 06 Nov 2026 00:03:05 +0000
Message-ID: <583824.patch.597f39aa8aef@nixpkgs.nixlore.dev>
In-Reply-To: <583824@nixpkgs.nixlore.dev>
References: <583824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583824/commits/597f39aa8aefc3bc29dcf2ef49154dfa05c55b3f
X-GitHub-Login: ddymko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubebuilder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index 5f644575aa21..7ae352dc7087 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -72,6 +72,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       hythera
       anthr76
+      ddymko
     ];
   };
 })
