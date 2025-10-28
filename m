From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] maintainers/team-list: update marketing team to current standing
Date: Tue, 28 Oct 2025 10:34:59 +0000
Message-ID: <456422.patch.ce10e184fbbc@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422/commits/ce10e184fbbc3c7932a2290c8a8a83d8d4f8b7c9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15c6fc06c68fb32e9d3f41fb44d52f874f2ce08d)
---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d7f557180234..da91d4d93beb 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -817,8 +817,12 @@ with lib.maintainers;
 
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
