From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sable-next: init at 2.3.8
Date: Mon, 12 Oct 2026 07:29:58 +0000
Message-ID: <573087.patch.edecfc2f8386@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087/commits/edecfc2f8386806236dd71a5cb58c5410b13e098
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sable-next frontend with its config.json, like sable for Sable 1.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16f763fffbec..666ca89397d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8671,6 +8671,11 @@ with pkgs;
     cinny-unwrapped = sable-unwrapped;
   };
 
+  sable-next = callPackage ../by-name/ci/cinny/package.nix {
+    pname = "sable-next";
+    cinny-unwrapped = sable-next-unwrapped;
+  };
+
   sweethome3d = recurseIntoAttrs (
     (callPackage ../applications/misc/sweethome3d { })
     // (callPackage ../applications/misc/sweethome3d/editors.nix {
