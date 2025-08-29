From: "Brian Lee" <blee@satstack.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] albyhub: disable nixpkgs-update
Date: Fri, 29 Aug 2025 19:56:40 +0000
Message-ID: <438364.patch.912d3338ebca@nixpkgs.nixlore.dev>
In-Reply-To: <438364@nixpkgs.nixlore.dev>
References: <438364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438364/commits/912d3338ebca245f1abac7ae76aeb50d5151d46a
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/albyhub/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
index 9707c1737a6f..b0773f51bf3d 100644
--- a/pkgs/by-name/al/albyhub/package.nix
+++ b/pkgs/by-name/al/albyhub/package.nix
@@ -96,3 +96,4 @@ buildGoModule (finalAttrs: {
     mainProgram = "albyhub";
   };
 })
+# nixpkgs-update: no auto update
