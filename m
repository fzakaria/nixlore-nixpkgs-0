From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: update marketing team to current standing
Date: Tue, 23 Sep 2025 04:28:37 +0000
Message-ID: <445406.patch.15c6fc06c68f@nixpkgs.nixlore.dev>
In-Reply-To: <445406@nixpkgs.nixlore.dev>
References: <445406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445406/commits/15c6fc06c68fb32e9d3f41fb44d52f874f2ce08d
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1446a3a372ea..4046a3f3e3cd 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -843,8 +843,12 @@ with lib.maintainers;
 
   marketing = {
     members = [
+      djacu
+      flyfloh
+      thilobillerbeck
       tomberek
     ];
+    githubTeams = [ "marketing-team" ];
     scope = "Marketing of Nix/NixOS/nixpkgs.";
     shortName = "Marketing";
     enableFeatureFreezePing = true;
