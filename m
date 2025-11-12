From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] team/nim: init
Date: Wed, 12 Nov 2025 08:16:48 +0000
Message-ID: <460881.patch.95e1e45298fa@nixpkgs.nixlore.dev>
In-Reply-To: <460881@nixpkgs.nixlore.dev>
References: <460881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460881/commits/95e1e45298fa58273801f3fdd03829be8b56ee92
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 maintainers/team-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 857e84b7d286..a0e4806e8121 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -706,6 +706,11 @@ with lib.maintainers;
     shortName = "NGI";
   };
 
+  nim = {
+    github = "nim";
+    enableFeatureFreezePing = true;
+  };
+
   # same as https://github.com/orgs/NixOS/teams/nix-team
   nix = {
     members = [
