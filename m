From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois@postu.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: update fslabs team
Date: Wed, 13 Aug 2025 06:45:39 +0000
Message-ID: <433289.patch.9cbf6a09eefd@nixpkgs.nixlore.dev>
In-Reply-To: <433289@nixpkgs.nixlore.dev>
References: <433289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433289/commits/9cbf6a09eefd1e7683201a27b6f34d3ad8870441
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 06436b41b626..0a710c3dd49f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -451,8 +451,9 @@ with lib.maintainers;
   fslabs = {
     # Verify additions to this team with at least one already existing member of the team.
     members = [
-      greaka
       lpostula
+      mockersf
+      NthTensor
     ];
     scope = "Group registration for packages maintained by Foresight Spatial Labs.";
     shortName = "Foresight Spatial Labs employees";
