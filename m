From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus: add miniharinn as a maintainer
Date: Thu, 09 Apr 2026 04:41:06 +0000
Message-ID: <508177.patch.e8fadeb6b6ac@nixpkgs.nixlore.dev>
In-Reply-To: <508177@nixpkgs.nixlore.dev>
References: <508177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508177/commits/e8fadeb6b6ac2b9b24684506993dd452d0750530
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index fae4e2500a89..810b82a0270c 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -216,6 +216,7 @@ buildGoModule (finalAttrs: {
       fpletz
       Frostman
       jpds
+      miniharinn
     ];
     mainProgram = "prometheus";
   };
