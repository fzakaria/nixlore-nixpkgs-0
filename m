From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: 11.6.1 -> 11.6.2
Date: Wed, 13 May 2026 12:45:46 +0000
Message-ID: <519781.patch.9cec97deeaf7@nixpkgs.nixlore.dev>
In-Reply-To: <519781@nixpkgs.nixlore.dev>
References: <519781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519781/commits/9cec97deeaf70279f8fbfb2aebca510728f53c89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 51e25ec144dc..78e38b3ed2c9 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -24,10 +24,10 @@
     #
     # Ensure you also check ../mattermostLatest/package.nix.
     regex = "^v(11\\.[67]\\.[0-9]+)$";
-    version = "11.6.1";
-    srcHash = "sha256-0TUh5qKi64jt3YhgCTceoizOGzqyt70Rh8VH+bSfS5o=";
+    version = "11.6.2";
+    srcHash = "sha256-yyTIE/RfaQ2d+0B78KZhDALMyPVVuXXDw687cIoHCJQ=";
     vendorHash = "sha256-bWl1rdVRTOJzS2HKKsSRhzVcH1sPgEAlRLjrc+/o0lo=";
-    npmDepsHash = "sha256-30xwoizNh6fAWS0YdEheXtcO6I9MjoFdCekvLnnoBMc=";
+    npmDepsHash = "sha256-EVOUQpOfZIN2r6jHCI3iolLWcPKm8cTCUoxK61DQZoM=";
   },
   ...
 }:
