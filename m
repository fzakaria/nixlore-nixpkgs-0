From: "yihanwu1024" <48046869+yihanwu1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird-latest-unwrapped: 161.0 -> 162.0
Date: Wed, 09 Dec 2026 14:47:54 +0000
Message-ID: <599865.patch.bf2b8de515eb@nixpkgs.nixlore.dev>
In-Reply-To: <599865@nixpkgs.nixlore.dev>
References: <599865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599865/commits/bf2b8de515eb9a41f549ecb9ee2934f3ab31f99e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93d0c710dd4f0ae12ccf6d6ad8779575f0d07dea)
---
 .../networking/mailreaders/thunderbird/packages.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 6faebee52662..41d21275f12c 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -84,8 +84,8 @@ rec {
   thunderbird = thunderbird-latest;
 
   thunderbird-latest = common {
-    version = "161.0";
-    sha512 = "8570e4a92c79a7f9fe4d90cba9d8eb6be50c6089520330ed56686f0b31de2067361e2f834960ce222ee96076c7a897323d18235029003bdf27d7c5b3b4543a43";
+    version = "162.0";
+    sha512 = "f67bf77d376073a8026a5af581d2bc4cba077c5bab2b560d2c02b2cc7709ec550ad5ef5f3f8efd08ff22094a69b2c1cb79437d442ff71aaea654b2f098021205";
 
     updateScript = callPackage ./update.nix {
       attrPath = "thunderbirdPackages.thunderbird-latest";
