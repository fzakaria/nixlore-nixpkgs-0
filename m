From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] filled in hash
Date: Tue, 13 Jan 2026 23:23:41 +0000
Message-ID: <479859.patch.a0f44637bccb@nixpkgs.nixlore.dev>
In-Reply-To: <479859@nixpkgs.nixlore.dev>
References: <479859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479859/commits/a0f44637bccb4657abc0fa415ab35f68c306a5cc
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index ae8a5c713a0c..430a301752fe 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -11,7 +11,7 @@ let
     owner = "oxalica";
     repo = "rust-overlay";
     rev = "master";
-    hash = lib.fakeHash;
+    hash = "sha256-Tg/kL8eKMpZtceDvBDQYU8zowgpr7ucFRnpP/AtfuRM=";
   };
 
   rustOverlay = import rustOverlaySrc;
