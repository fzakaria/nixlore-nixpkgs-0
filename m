From: "Gaute T. Ravndal" <tnhgrge@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: fix cargoHash
Date: Thu, 15 Oct 2026 14:40:53 +0000
Message-ID: <574484.patch.b1723b3dad1a@nixpkgs.nixlore.dev>
In-Reply-To: <574484@nixpkgs.nixlore.dev>
References: <574484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574484/commits/b1723b3dad1a7f7b61ea39fedd2cd78aae9ea86b
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 9578851b6893..2dde88c2d8f5 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-fhOFE82d6GWaR1/jeCNKHAcFgEc83+Gn9xF/czQFp0E=";
   };
 
-  cargoHash = "sha256-1xgpqoJeIXf7WqWYCHNPz5XzgbM8WtydGzT0q1qSYts=";
+  cargoHash = "sha256-t4x5FaOuUUG98TqTjumdisizTDcdueOh4da2kj7wUDo=";
 
   separateDebugInfo = true;
 
