From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat: set startupWMClass on desktop entry
Date: Tue, 12 May 2026 12:44:39 +0000
Message-ID: <519408.patch.08d1e2a1a0bf@nixpkgs.nixlore.dev>
In-Reply-To: <519408@nixpkgs.nixlore.dev>
References: <519408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519408/commits/08d1e2a1a0bfcb05f2a7f2ac048d3611ad4f7dd7
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluffychat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index b9f4426b0fd5..e00a5cffd5de 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -93,6 +93,7 @@ flutter341.buildFlutterApplication (
           "Network"
           "InstantMessaging"
         ];
+        startupWMClass = "fluffychat";
       })
     ];
 
