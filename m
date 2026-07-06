From: "jose" <jc@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mattermost: 11.7.4 -> 11.7.6
Date: Mon, 06 Jul 2026 03:34:50 +0000
Message-ID: <538858.patch.c8dc6e9f5566@nixpkgs.nixlore.dev>
In-Reply-To: <538858@nixpkgs.nixlore.dev>
References: <538858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538858/commits/c8dc6e9f55660a86ee85537c15e34a4ee0a5cfe3
X-GitHub-Login: josecg23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mattermost/mattermost-remove-free-banner.patch       | 2 +-
 pkgs/by-name/ma/mattermost/package.nix                      | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/mattermost-remove-free-banner.patch b/pkgs/by-name/ma/mattermost/mattermost-remove-free-banner.patch
index 800693802578..d413cf2f7849 100644
--- a/pkgs/by-name/ma/mattermost/mattermost-remove-free-banner.patch
+++ b/pkgs/by-name/ma/mattermost/mattermost-remove-free-banner.patch
@@ -77,7 +77,7 @@ index 852046de70..a310da48f4 100644
              historyApiFallback: {
                  index: '/static/root.html',
              },
-+            client {
++            client: {
 +                overlay: false,
 +            },
          },
diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 077e35239ed7..80bb78aae6aa 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -27,10 +27,10 @@
     #
     # Ensure you also check ../mattermostLatest/package.nix.
     regex = "^v(11\\.7\\.[0-9]+)$";
-    version = "11.7.4";
-    srcHash = "sha256-kO4ntGffvMis7JFZLMpnPdjotPiZ/kJcxeKoMjXAZ3U=";
+    version = "11.7.6";
+    srcHash = "sha256-oMjfSX45+sEQwNpNVDTOlCBUK7OSBCCKpaUMMrRzdQM=";
     vendorHash = "sha256-XaXqQN20c3DhW2/L0zhTA8dLeRp4MyBxUKpiMVwp/7s=";
-    npmDepsHash = "sha256-lqgYZAGCjChGwBKACKKiMRzI2WP0ByanMMIVxo/h8t8=";
+    npmDepsHash = "sha256-F7o+AVM1WiuHKDQaqHbxDjWT1vAiddh4/D8EktxncAs=";
   },
   ...
 }:
