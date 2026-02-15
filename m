From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] mmtc: add figsoda to maintainers
Date: Sun, 15 Feb 2026 16:53:36 +0000
Message-ID: <490745.patch.40dda08e4b85@nixpkgs.nixlore.dev>
In-Reply-To: <490745@nixpkgs.nixlore.dev>
References: <490745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490745/commits/40dda08e4b856283e85a38f6fa68b77310218602
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e8e693cf4a9e04c8653f6434bdf645f5aaadff5)
---
 pkgs/by-name/mm/mmtc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mmtc/package.nix b/pkgs/by-name/mm/mmtc/package.nix
index c349ea017dfd..4d0e8b20715b 100644
--- a/pkgs/by-name/mm/mmtc/package.nix
+++ b/pkgs/by-name/mm/mmtc/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/figsoda/mmtc";
     changelog = "https://github.com/figsoda/mmtc/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mpl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ figsoda ];
     mainProgram = "mmtc";
   };
 }
