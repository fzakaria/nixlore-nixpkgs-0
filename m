From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] dotnetCorePackages.dotnet_10.vmr: 10.0.4 -> 10.0.5
Date: Tue, 17 Mar 2026 18:15:03 +0000
Message-ID: <500779.patch.1b060c15495f@nixpkgs.nixlore.dev>
In-Reply-To: <500779@nixpkgs.nixlore.dev>
References: <500779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500779/commits/1b060c15495f2953d57ba909654ee9f048adce1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c34756c9952090f845941b94d478bf89ec2e42a0)
---
 .../compilers/dotnet/10/release-info.json          |  2 +-
 pkgs/development/compilers/dotnet/10/release.json  | 14 +++++++-------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10/release-info.json b/pkgs/development/compilers/dotnet/10/release-info.json
index 0ef8bd273420..d172b8dd4163 100644
--- a/pkgs/development/compilers/dotnet/10/release-info.json
+++ b/pkgs/development/compilers/dotnet/10/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-YGnrqUk70MIDlMyxRTgHaPzsrtK0eZ4lJPDccYbsHHk=",
+  "tarballHash": "sha256-xjToSdtSQkt1yCwBARbLgpC8lSQxt8z2B47XNl1XuQ4=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.103-servicing.26075.103.centos.10-x64.tar.gz",
   "artifactsHash": "sha256-cR5qVJhCDC5O5es28aF3KAmD/AFmfuX6P15xh9vH1eM="
 }
diff --git a/pkgs/development/compilers/dotnet/10/release.json b/pkgs/development/compilers/dotnet/10/release.json
index d84157ca24e8..5d0ad98de4d2 100644
--- a/pkgs/development/compilers/dotnet/10/release.json
+++ b/pkgs/development/compilers/dotnet/10/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "10.0.4",
+  "release": "10.0.5",
   "channel": "10.0",
-  "tag": "v10.0.104",
-  "sdkVersion": "10.0.104",
-  "runtimeVersion": "10.0.4",
-  "aspNetCoreVersion": "10.0.4",
+  "tag": "v10.0.105",
+  "sdkVersion": "10.0.105",
+  "runtimeVersion": "10.0.5",
+  "aspNetCoreVersion": "10.0.5",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "80d3e14f5e08b4888f464e3cd0d0b2445b63ec46",
-  "officialBuildId": "20260219.10"
+  "sourceVersion": "a612c2a1056fe3265387ae3ff7c94eba1505caf9",
+  "officialBuildId": "20260303.11"
 }
