From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 6.17-rc2 -> 6.17-rc3
Date: Wed, 27 Aug 2025 17:21:39 +0000
Message-ID: <437588.patch.687c37c1e4c5@nixpkgs.nixlore.dev>
In-Reply-To: <437588@nixpkgs.nixlore.dev>
References: <437588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437588/commits/687c37c1e4c58df795f2a3ada05127629d6b1198
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 811a227f1b283f36e1ed77b3db37d4ab106eca36)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 76b51e7a95cf..8da20935de80 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,8 @@
 {
     "testing": {
-        "version": "6.17-rc2",
-        "hash": "sha256:1ax2gjbs4l8pgkwp3qwy3mxyfxdvbv02943yj4iw5df7h3x50wcz"
+        "version": "6.17-rc3",
+        "hash": "sha256:0kmlj35yqki4ibh15j8qx8202dh64fxl0nx737afg6i0k47rk1yd",
+        "lts": false
     },
     "6.1": {
         "version": "6.1.148",
