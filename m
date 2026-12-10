From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_11: mark EOL
Date: Thu, 10 Dec 2026 02:28:51 +0000
Message-ID: <600130.patch.933a96ca384a@nixpkgs.nixlore.dev>
In-Reply-To: <600130@nixpkgs.nixlore.dev>
References: <600130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600130/commits/933a96ca384a15573472a5859676df2d2e75e1b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3432a59988603f7c31c520698e4b92588a89a46)
---
 pkgs/servers/kanidm/1_11.nix | 1 +
 pkgs/top-level/release.nix   | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/servers/kanidm/1_11.nix b/pkgs/servers/kanidm/1_11.nix
index 45d53946889b..c71a357181a0 100644
--- a/pkgs/servers/kanidm/1_11.nix
+++ b/pkgs/servers/kanidm/1_11.nix
@@ -3,4 +3,5 @@ import ./generic.nix {
   hash = "sha256-W7LkbHu2jS5pB63eTvmKsypOzL/bzm/5ssnzlpME6jc=";
   cargoHash = "sha256-pn1g0sesG9YtFf/qUvrSHW/m+2rHEyeZGzW1V5XRT+Y=";
   eolDate = "2026-12-01";
+  unsupported = true;
 }
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 8cb14f58e08f..57b7ddc66ac1 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -45,6 +45,8 @@
       # Exceptional unsafe packages that we still build and distribute,
       # so users choosing to allow don't have to rebuild them every time.
       permittedInsecurePackages = [
+        "kanidm_1_11-1.11.2"
+        "kanidmWithSecretProvisioning_1_11-1.11.2"
         "olm-3.2.16" # see PR #347899
         "kanidm_1_10-1.10.5"
         "kanidmWithSecretProvisioning_1_10-1.10.5"
