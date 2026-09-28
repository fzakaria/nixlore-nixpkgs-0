From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime4-dev: 4212 -> 4214
Date: Mon, 28 Sep 2026 23:31:23 +0000
Message-ID: <568052.patch.1f0044c82968@nixpkgs.nixlore.dev>
In-Reply-To: <568052@nixpkgs.nixlore.dev>
References: <568052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568052/commits/1f0044c82968a2a839d7b4a6d1149e38e6872d26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime/4/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/packages.nix b/pkgs/applications/editors/sublime/4/packages.nix
index 2eec00b1c852..b2d4e5f4eab8 100644
--- a/pkgs/applications/editors/sublime/4/packages.nix
+++ b/pkgs/applications/editors/sublime/4/packages.nix
@@ -11,9 +11,9 @@ in
   } { };
 
   sublime4-dev = common {
-    buildVersion = "4212";
+    buildVersion = "4214";
     dev = true;
-    x64sha256 = "AA6ZsWNXs6J4JXI0tbJPDoAhoN8Jj58jhD0hLnTEFNI=";
-    aarch64sha256 = "oz9Y7JgQEQskPF23bw6LfBMi0Rke8DDOok0H4ZD+uS0=";
+    x64sha256 = "KrAMdjZreCzr00sO+QXoI11TB4wmHGQz9meMiIY9uR8=";
+    aarch64sha256 = "OQ6EL24mVETY4PdcZi1UKbWgNTreMq9TrP9fFN1qDfk=";
   } { };
 }
