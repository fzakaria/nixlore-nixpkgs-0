From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] brave-origin-beta,brave-origin-nightly: fix icons
Date: Fri, 24 Apr 2026 18:46:46 +0000
Message-ID: <513143.patch.4e4d0607ae05@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143/commits/4e4d0607ae05a13521b4fdebcb54a48552e8da0d
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/brave/make-brave.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index 4e0cd970187c..194060ebfc9d 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -128,9 +128,8 @@ let
       appIdStem = "com.brave.Origin";
       darwinStem = "Brave Origin";
       changelogFile = "CHANGELOG_DESKTOP_ORIGIN.md";
-      # origin keeps icons un-suffixed, because the parent directory already
-      # encodes the channel.
-      iconsCarryChannelSuffix = false;
+      # origin ships its icons with a channel suffix in the filename.
+      iconsCarryChannelSuffix = true;
       homepages = {
         beta = "https://brave.com/origin/download-beta/";
         nightly = "https://brave.com/origin/download-nightly/";
