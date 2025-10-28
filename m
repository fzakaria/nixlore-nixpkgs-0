From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add darwin-maintainers
Date: Tue, 28 Oct 2025 08:57:54 +0000
Message-ID: <456407.patch.19edfd75a9f7@nixpkgs.nixlore.dev>
In-Reply-To: <456407@nixpkgs.nixlore.dev>
References: <456407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456407/commits/19edfd75a9f787516ff3b344d8678b5b70c9877e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9774b61d7e25..d11950876ba1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -254,6 +254,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  darwin-maintainers = {
+    github = "darwin-maintainers";
+  };
+
   deshaw = {
     # Verify additions to this team with at least one already existing member of the team.
     members = [
