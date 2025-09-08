From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] fix: 10gb disk
Date: Mon, 08 Sep 2025 09:46:59 +0000
Message-ID: <441161.patch.6b3826779c97@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/6b3826779c971d23695b5f42b2492e59b53e7c0e
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
index 285b5efbd354..f0ae33771cfd 100644
--- a/nixos/tests/gitlab/runner.nix
+++ b/nixos/tests/gitlab/runner.nix
@@ -63,7 +63,7 @@ in
         ];
 
         virtualisation = {
-          diskSize = 50000;
+          diskSize = 10000;
         };
 
         # Define the Gitlab Runner.
