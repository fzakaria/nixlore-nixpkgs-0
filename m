From: "cottand" <nico.dc@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nomad: nomad_1_11 -> nomad_2_0
Date: Mon, 02 Nov 2026 23:13:17 +0000
Message-ID: <582456.patch.f63955c819d1@nixpkgs.nixlore.dev>
In-Reply-To: <582456@nixpkgs.nixlore.dev>
References: <582456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582456/commits/f63955c819d1d6eeba0f7f676b72d7d4fe8c466c
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/nomad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index 9800a304b599..f737c8f68590 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -80,7 +80,7 @@ rec {
   # Upstream partially documents used Go versions here
   # https://github.com/hashicorp/nomad/blob/master/contributing/golang.md
 
-  nomad = nomad_1_11;
+  nomad = nomad_2_0;
 
   nomad_2_1 = generic {
     buildGoModule = buildGo127Module;
