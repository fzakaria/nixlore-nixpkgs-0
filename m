From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aw-notify: relax rubicon-objc
Date: Thu, 03 Dec 2026 22:08:27 +0000
Message-ID: <597229.patch.755a28548634@nixpkgs.nixlore.dev>
In-Reply-To: <597229@nixpkgs.nixlore.dev>
References: <597229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597229/commits/755a285486345401451296cc0c1186755bbe4793
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/activitywatch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index dde62850267b..c461fbd7c06a 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -175,6 +175,7 @@ rec {
 
     pythonRelaxDeps = [
       "desktop-notifier"
+      "rubicon-objc"
     ];
 
     pythonImportsCheck = [ "aw_notify" ];
