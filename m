From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thunderbird-esr: 128.x -> 140.x
Date: Tue, 26 Aug 2025 16:03:34 +0000
Message-ID: <437166.patch.4e4b50b05edc@nixpkgs.nixlore.dev>
In-Reply-To: <437166@nixpkgs.nixlore.dev>
References: <437166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437166/commits/4e4b50b05edca55bfd7a7f948a9d1c01f2c3402b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6751f53b542c9720752088c2dbbbf49110d3189d)
---
 .../networking/mailreaders/thunderbird/packages.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 98278ee4bb3d..845e92589aa5 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -103,7 +103,7 @@ rec {
   };
 
   # Eventually, switch to an updateScript without versionPrefix hardcoded...
-  thunderbird-esr = thunderbird-128;
+  thunderbird-esr = thunderbird-140;
 
   thunderbird-140 = common {
     applicationName = "Thunderbird ESR";
