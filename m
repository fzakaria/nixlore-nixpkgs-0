From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mattermost: 10.11.18 -> 10.11.20
Date: Mon, 15 Jun 2026 19:12:55 +0000
Message-ID: <532061.patch.a2d42e2feb6f@nixpkgs.nixlore.dev>
In-Reply-To: <532061@nixpkgs.nixlore.dev>
References: <532061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532061/commits/a2d42e2feb6fefd98f0b549dc1a21aa1a27048b1
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Unstable has gone onto 11.7
---
 pkgs/by-name/ma/mattermost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index a724c52b516d..2d285b18ec7e 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -26,10 +26,10 @@
     #
     # Ensure you also check ../mattermostLatest/package.nix.
     regex = "^v(10\\.11\\.[0-9]+)$";
-    version = "10.11.18";
-    srcHash = "sha256-oHBuC31mvWiPbL6iOBg7yTxCXQbXmnfsCvSTGdmz+xk=";
+    version = "10.11.20";
+    srcHash = "sha256-t4mdb1agOl5k+IaHXy1hnpBsp/OfKwrJSuWZR9atnrY=";
     vendorHash = "sha256-zngDxO3UCuB53PMpaE+ga8v2FL5l78BD2NmJsu+zZ00=";
-    npmDepsHash = "sha256-p9dq31qw0EZDQIl2ysKE38JgDyLA6XvSv+VtHuRh+8A=";
+    npmDepsHash = "sha256-CBv8LQtuSxxySM5A+FubEFbGSMQqdkD09pCcXS+Nx1s=";
     lockfileOverlay = ''
       unlock(.; "@floating-ui/react"; "channels/node_modules/@floating-ui/react")
     '';
