From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: remove steamwalker
Date: Thu, 13 Aug 2026 12:02:48 +0000
Message-ID: <552267.patch.95914c639538@nixpkgs.nixlore.dev>
In-Reply-To: <552267@nixpkgs.nixlore.dev>
References: <552267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552267/commits/95914c639538ffe60649d91a3a52d9011acd9edb
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 6 ------
 pkgs/by-name/kr/krill/package.nix | 5 +----
 pkgs/by-name/rt/rtrtr/package.nix | 2 +-
 3 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 299a9bf8b162..4d2b8a7b06a1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27499,12 +27499,6 @@
     name = "Leigh Capili";
     keys = [ { fingerprint = "05E7 89C9 142C DD05 8261  4EF8 5943 2144 444F B382"; } ];
   };
-  steamwalker = {
-    email = "steamwalker@xs4all.nl";
-    github = "steamwalker";
-    githubId = 94006354;
-    name = "steamwalker";
-  };
   Stebalien = {
     email = "steven@stebalien.com";
     github = "Stebalien";
diff --git a/pkgs/by-name/kr/krill/package.nix b/pkgs/by-name/kr/krill/package.nix
index d2d8601abc07..9e41baedbed6 100644
--- a/pkgs/by-name/kr/krill/package.nix
+++ b/pkgs/by-name/kr/krill/package.nix
@@ -51,10 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/NLnetLabs/krill";
     changelog = "https://github.com/NLnetLabs/krill/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      steamwalker
-      stepbrobd
-    ];
+    maintainers = with lib.maintainers; [ stepbrobd ];
     teams = [ lib.teams.ngi ];
   };
 })
diff --git a/pkgs/by-name/rt/rtrtr/package.nix b/pkgs/by-name/rt/rtrtr/package.nix
index 30c165da50e6..91d9a15957af 100644
--- a/pkgs/by-name/rt/rtrtr/package.nix
+++ b/pkgs/by-name/rt/rtrtr/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/NLnetLabs/rtrtr";
     changelog = "https://github.com/NLnetLabs/rtrtr/blob/v${finalAttrs.version}/Changelog.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ steamwalker ];
+    maintainers = [ ];
     mainProgram = "rtrtr";
   };
 })
