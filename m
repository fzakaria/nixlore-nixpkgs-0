From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-esr: 140.x -> 153.x
Date: Thu, 27 Aug 2026 16:39:45 +0000
Message-ID: <557102.patch.f360c1119acc@nixpkgs.nixlore.dev>
In-Reply-To: <557102@nixpkgs.nixlore.dev>
References: <557102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557102/commits/f360c1119accec1b7a33060bb7c557395cdc0285
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 140 branch gets EOL in October, but I think nixpkgs master/unstable
can switch already, as the default got to 154 now and firefox-esr
also switched to 153 in commit 83a9ed7c65108.

(cherry picked from commit db13d612a220be3ce7e2698dd8691f7ad7a7407e)
---
 .../networking/mailreaders/thunderbird/packages.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 3a8750095f03..482eb848f059 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -86,7 +86,7 @@ rec {
   };
 
   # Eventually, switch to an updateScript without versionPrefix hardcoded...
-  thunderbird-esr = thunderbird-140;
+  thunderbird-esr = thunderbird-153;
 
   thunderbird-153 = common {
     applicationName = "Thunderbird ESR";
