From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crd2pulumi: drop myself from maintainers
Date: Wed, 22 Oct 2025 07:49:28 +0000
Message-ID: <454474.patch.93d6f018a2c6@nixpkgs.nixlore.dev>
In-Reply-To: <454474@nixpkgs.nixlore.dev>
References: <454474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454474/commits/93d6f018a2c692d18651182cf531cc63b029bbce
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using this package anymore.
---
 pkgs/by-name/cr/crd2pulumi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crd2pulumi/package.nix b/pkgs/by-name/cr/crd2pulumi/package.nix
index f14c9851b715..56b61ba95416 100644
--- a/pkgs/by-name/cr/crd2pulumi/package.nix
+++ b/pkgs/by-name/cr/crd2pulumi/package.nix
@@ -30,6 +30,6 @@ buildGoModule rec {
     mainProgram = "crd2pulumi";
     homepage = "https://github.com/pulumi/crd2pulumi";
     license = licenses.asl20;
-    maintainers = with maintainers; [ flokli ];
+    maintainers = [ ];
   };
 }
