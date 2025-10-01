From: "azey" <me@azey.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rke2: add azey7f as maintainer
Date: Wed, 01 Oct 2025 22:46:05 +0000
Message-ID: <447847.patch.5c23a1c351a3@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847/commits/5c23a1c351a33171323e8fcf8902140dff6b0925
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rke2/builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index e8b3809b6156..99bfa58a1d82 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -157,6 +157,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/rancher/rke2/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
+      azey7f
       rorosen
       zimbatm
       zygot
