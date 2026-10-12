From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] k3s_1_37: 1.37.0+k3s1 -> 1.37.1+k3s1
Date: Mon, 12 Oct 2026 20:38:53 +0000
Message-ID: <573358.patch.8a17d94c5de3@nixpkgs.nixlore.dev>
In-Reply-To: <573358@nixpkgs.nixlore.dev>
References: <573358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573358/commits/8a17d94c5de3475a129d05849dccbd163e0b3e47
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/k3s/1_37/images-versions.json     | 22 +++++++++----------
 .../networking/cluster/k3s/1_37/versions.nix  |  8 +++----
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
index bd3e07168bd3..990d00a74c07 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.0%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "936f0ef6acaacb1950367308fbbe0388244df2ffc2a80cbd99e1f01ddde413e7"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "b4fc2c9bd131aaa390c5dfbe1bfcddf99a24c9a4809f004b71743e6bb9011204"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.0%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "0b4ff0d6e233de54be4e16cb5aa298fd53ad88f66ad8ae31093b5ef4dcefcdd0"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "865b2a63ad7a63fc0db17b7fc2985bf4ae11d5ae93ca1472be6218d20aeb6b23"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.0%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "b7d9f8e94a28d0f70b8b9d6782f3d3190fe94b0b19fca4554e41ad3dbdee1f3f"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "6ab125d1b0198ce7656f84ad1868a632d6260aaf7db78fbb80275734792fd6f2"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.0%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "be1628b6beb17937140171374beed94e550a9c3c8ea98eec23ae6f21ca8493f1"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "166e7cd843d870bf57270746ef430899cacad94941ef139f84ca24c77b96be63"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.0%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "d1b534c7b5b67e06fdea2231813b3adc596ba36d7a63699fec1eb23e3c0baf17"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "d26ded86189def652dba00532a5b3cd866800e6a450bf194e1431027b6d0aafc"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.0%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
     "sha256": "b3bd28d3a20144927b25ebb1d255a16ce55bb050b9af5e63abd1bf91c0838fe5"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_37/versions.nix b/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
index c75fcb9cceba..489b3964852f 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
@@ -1,8 +1,8 @@
 {
-  k3sVersion = "1.37.0+k3s1";
-  k3sCommit = "bb7cf0657bafdfbb4349d1740810442d09c2248a";
-  k3sRepoSha256 = "0glzg974w7f0jdaljr9bxw36qv53chii25rjbrvlbzlyzjq19wws";
-  k3sVendorHash = "sha256-AObmRWcIyFDy1aTA66LLFYnnUQzpf6+Ts6HQRA3i26A=";
+  k3sVersion = "1.37.1+k3s1";
+  k3sCommit = "356c025475bbefaa09cf0d7e48e8e2adbbde57db";
+  k3sRepoSha256 = "0yj5jshbli5nr0rai5lpswqby8jbmdblkszhq7vadqia0rjgas34";
+  k3sVendorHash = "sha256-wnGMzi4b9ooV7jRNrr9GiU5jHZrMzijdVOIoGZSSfuA=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
   k3sRootVersion = "0.15.2";
