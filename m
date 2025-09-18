From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thunderbird-esr-unwrapped: 140.2.1esr -> 140.3.0esr
Date: Thu, 18 Sep 2025 06:55:04 +0000
Message-ID: <443959.patch.8f4070e4aa1a@nixpkgs.nixlore.dev>
In-Reply-To: <443959@nixpkgs.nixlore.dev>
References: <443959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443959/commits/8f4070e4aa1aff0b50dd02864d83521087f89efa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.thunderbird.net/en-US/thunderbird/140.3.0esr/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-78/

Fixes: CVE-2025-10527, CVE-2025-10528, CVE-2025-10529, CVE-2025-10532,
       CVE-2025-10533, CVE-2025-10536, CVE-2025-10537
(cherry picked from commit 706fcecf8fb6df485d491d80c81cd81dbad92cad)
---
 .../networking/mailreaders/thunderbird/packages.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index bbc85656b162..5e7d3154505d 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -108,8 +108,8 @@ rec {
   thunderbird-140 = common {
     applicationName = "Thunderbird ESR";
 
-    version = "140.2.1esr";
-    sha512 = "fccef5b8d60cd1aace585f253f52587cb3ff9384bcca2e150d4b52c8106dcd19e4d911f0ac634c0adef2da5034169c81667a5634ee14a5f5fd7cf194f6b86576";
+    version = "140.3.0esr";
+    sha512 = "82a9c4aa250b01e0e4d53890b0337972e46504636831c1b6307b841c4c5aeec86482b2da3c1666c46e870a75f6cb54db9f759664688b382ad66efa647145d900";
 
     updateScript = callPackage ./update.nix {
       attrPath = "thunderbirdPackages.thunderbird-140";
