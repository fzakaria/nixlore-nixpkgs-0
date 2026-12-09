From: "yihanwu1024" <48046869+yihanwu1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thunderbird-153-unwrapped: 153.7.0esr -> 153.9.0esr
Date: Wed, 09 Dec 2026 14:48:07 +0000
Message-ID: <599866.patch.8508644f2812@nixpkgs.nixlore.dev>
In-Reply-To: <599866@nixpkgs.nixlore.dev>
References: <599866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599866/commits/8508644f28120b097e3665d22ba8b42ef4761aa5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 034440f2b3c0e43657c46f10904fb34c1dba05e1)
---
 .../networking/mailreaders/thunderbird/packages.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 57f536a25694..b89b6d75a599 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -100,8 +100,8 @@ rec {
   thunderbird-153 = common {
     applicationName = "Thunderbird ESR";
 
-    version = "153.7.0esr";
-    sha512 = "fb963b005cfb255c607acab81762d385a0768dff2c09ce3f373f6d7f6fd04c3448bfe526aef1f772775f2a779e5d85457ec9989316fd6d82e7a620621429bef3";
+    version = "153.9.0esr";
+    sha512 = "906f3718a42eadfc6df609064bef6df3e5cde730295ef97594d83951d6579a5698e5e86b4fc09584b827a5d214ef6055bc505dd59be47999801f24becaa14568";
 
     updateScript = callPackage ./update.nix {
       attrPath = "thunderbirdPackages.thunderbird-153";
