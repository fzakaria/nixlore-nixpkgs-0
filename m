From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] dependabot-cli: Remove myself as maintainer
Date: Sat, 30 Aug 2025 16:02:14 +0000
Message-ID: <438656.patch.970330e6524d@nixpkgs.nixlore.dev>
In-Reply-To: <438656@nixpkgs.nixlore.dev>
References: <438656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438656/commits/970330e6524d95f758f9d19422c5b10a561af692
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16c819bb917c13c005e08543acae7084e6bf6fbb)
---
 pkgs/by-name/de/dependabot-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
index a2ec545a7e32..4d04b29dd1b2 100644
--- a/pkgs/by-name/de/dependabot-cli/package.nix
+++ b/pkgs/by-name/de/dependabot-cli/package.nix
@@ -106,7 +106,6 @@ buildGoModule {
     homepage = "https://github.com/dependabot/cli";
     license = licenses.mit;
     maintainers = with maintainers; [
-      l0b0
       infinisil
     ];
   };
