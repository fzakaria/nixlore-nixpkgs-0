From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: 159.0.1-1 -> 160.0-1
Date: Wed, 11 Nov 2026 16:39:50 +0000
Message-ID: <586803.patch.2ce23c65e8a3@nixpkgs.nixlore.dev>
In-Reply-To: <586803@nixpkgs.nixlore.dev>
References: <586803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586803/commits/2ce23c65e8a3a5467addf0230800ed009dcf6648
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff6abf30fed948915810782d88633923f9086419)
---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix |  2 +-
 pkgs/by-name/li/librewolf-unwrapped/src.json      | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index 468f52ef4b33..fa1fc0a17675 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -39,8 +39,8 @@ rec {
       patch -p1 < ${source}/$patch_name
     done <${source}/assets/patches.txt
 
+    sed -i 's/e2bc0630d2a94105a5211a3595a824f52f9031ef515080013700849887150230/633b003cb5b0157e739e9d920c7b126e544e66fe839a06f70718118818f9e5fb/g' third_party/rust/glean-core/.cargo-checksum.json
     sed -i 's/8b28662ab15031496b495fa701f211aa336c119b99c25b522be6f396a1231891/c07441d4938b3331ea81162efc079a489c7c75c48f63b6d6741f699ab420de73/g' third_party/rust/glean-core/.cargo-checksum.json
-    sed -i 's/ada8f059f0fa8a3a82315606318429d3a70200bbb2886d1a1bcaad2856a6303b/70a4a176b6494fce419e590180bc9c631945282ded0ab05bc1591bdd37b65093/g' third_party/rust/glean-core/.cargo-checksum.json
 
     find . -type f -name '*.yaml' -exec sed -i 's/follows_collection_enabled: false/follows_collection_enabled: true/g' {} +
 
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 996af9e1677f..99c89396ae0f 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "159.0.1-1",
+  "packageVersion": "160.0-1",
   "source": {
-    "rev": "159.0.1-1",
-    "hash": "sha256-5SEkOGn671T8XHSqPv/jQXXqXwrXBeLOkoxkOkcadZY="
+    "rev": "160.0-1",
+    "hash": "sha256-uejUKUQkIT2RC7sQaCumfS44HBT9uj9mofGEQXGG6OY="
   },
   "firefox": {
-    "version": "159.0.1",
-    "hash": "sha512-5zdcDBg2GyL6HS5v1fak/yCyLnCQpkvzLX73ntsKZJmDQ5uOboAQb+UbuWaZvdMJbJIf4ZjRtGAZOmbW2PInpA=="
+    "version": "160.0",
+    "hash": "sha512-kgmmLeHug/4FdQt3pDnciSgOv3OLUlfYSvGh+vL0u/UFVY/qwSbnEDPI3hpIJlcXwDQa9OhVE05Z0bS1ud2CDw=="
   }
 }
