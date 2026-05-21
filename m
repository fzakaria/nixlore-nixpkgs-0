From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rke2: enable __structuredAttrs for all packages
Date: Thu, 21 May 2026 09:44:38 +0000
Message-ID: <522596.patch.e90f7606c95b@nixpkgs.nixlore.dev>
In-Reply-To: <522596@nixpkgs.nixlore.dev>
References: <522596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522596/commits/e90f7606c95b6e7733d4b9cad67664e22de8983a
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rke2/builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index c7d65fac7374..29b42d02e6b0 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -46,6 +46,7 @@ lib:
   nixosTests,
 }:
 buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
   pname = "rke2";
   version = rke2Version;
 
