From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] teams/radicle: init
Date: Mon, 30 Mar 2026 18:07:06 +0000
Message-ID: <505062.patch.4e7d8c4bf011@nixpkgs.nixlore.dev>
In-Reply-To: <505062@nixpkgs.nixlore.dev>
References: <505062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505062/commits/4e7d8c4bf0113c42109bf0362a350de6c4b9e395
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f1494af7f5d5ec076e75450f3d3e2f95b3a7549)
---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3c791e8a9edf..e5c0bdf1578d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -849,6 +849,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  radicle = {
+    github = "radicle";
+  };
+
   redcodelabs = {
     members = [
       unrooted
