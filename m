From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: 11.7.15 -> 11.7.16
Date: Sun, 06 Dec 2026 08:15:10 +0000
Message-ID: <598243.patch.07606ff4189d@nixpkgs.nixlore.dev>
In-Reply-To: <598243@nixpkgs.nixlore.dev>
References: <598243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598243/commits/07606ff4189d4c038db7781349d49f328b0b0321
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07b89d9e3de2f43a5134b1a38c2c3e8dd7532423)
---
 pkgs/by-name/ma/mattermost/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 6a3958471c3d..1d08e4601c7f 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -27,10 +27,10 @@
     #
     # Ensure you also check ../mattermostLatest/package.nix.
     regex = "^v(11\\.7\\.[0-9]+)$";
-    version = "11.7.15";
-    srcHash = "sha256-Dj0QA0pqKI7u1PtZaMnJDut6eXey1JjFrZMwQI49loY=";
-    vendorHash = "sha256-rQU8vDyKxxkVAF9wEjQbQ8abKm7K8MIFWEmW6TPggFY=";
-    npmDepsHash = "sha256-xNyf2atXX5w4JPAPTra95m+vcHqddIRfIGnlwxAQ/iI=";
+    version = "11.7.16";
+    srcHash = "sha256-3a7glTg1AE3VEFyBxr2kbZj3oh+2t+LQsE4NJIdlwWw=";
+    vendorHash = "sha256-X4tuQhPdwh9Fo2AfyyI6bWtWp1HZmk/330r6Kx+6qTs=";
+    npmDepsHash = "sha256-NdZ5EyZnrVQ4xxm/JGCtymuIdkRVj6O27P5tUjvZqKA=";
     lockfileOverlay = ''
       .packages["node_modules/rollup"] |= (del(.resolved, .integrity) | .version = "2.80.0")
     '';
