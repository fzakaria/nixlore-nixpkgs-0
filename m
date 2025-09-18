From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird-latest-unwrapped: 142.0 -> 143.0
Date: Thu, 18 Sep 2025 06:55:03 +0000
Message-ID: <443959.patch.83cb74c21a05@nixpkgs.nixlore.dev>
In-Reply-To: <443959@nixpkgs.nixlore.dev>
References: <443959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443959/commits/83cb74c21a056a597f406ffb56d52eccdfc051a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.thunderbird.net/en-US/thunderbird/143.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-77/

Fixes: CVE-2025-10527, CVE-2025-10528, CVE-2025-10529, CVE-2025-10531,
       CVE-2025-10532, CVE-2025-10533, CVE-2025-10534, CVE-2025,10536,
       CVE-2025-10537
(cherry picked from commit d0add0f1b2cdcf0bff6667c71b5f47698430c80d)
---
 .../networking/mailreaders/thunderbird/packages.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 868c7a25cf8f..bbc85656b162 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -94,8 +94,8 @@ rec {
   thunderbird = thunderbird-latest;
 
   thunderbird-latest = common {
-    version = "142.0";
-    sha512 = "9a871846fc395c69688310dbf4a4569b75d3b2952a34ba1f7dc9ef5a60a34bd740087b4abb2a1a4d522dfa9d6640f2f4fcc9972a2b72160d1ed3e0df71c2901c";
+    version = "143.0";
+    sha512 = "128fb1ed35561cceb847b09c881968b474c9fc2cf7bf027f20c2d5b03366116e058b471f98cad4606a720f65d99c60ed3b4301b9e57b5971001adb3e00a51cc5";
 
     updateScript = callPackage ./update.nix {
       attrPath = "thunderbirdPackages.thunderbird-latest";
