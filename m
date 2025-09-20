From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers.teams: remove release-engineers form feature freez ping
Date: Sat, 20 Sep 2025 17:09:49 +0000
Message-ID: <444703.patch.be5db65b27cc@nixpkgs.nixlore.dev>
In-Reply-To: <444703@nixpkgs.nixlore.dev>
References: <444703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444703/commits/be5db65b27cc3884d26e511861f16c793b37a516
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this github team no longer exists
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 962f02399dbb..1446a3a372ea 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -407,7 +407,6 @@ with lib.maintainers;
     members = [ ];
     githubTeams = [
       "nixpkgs-committers"
-      "release-engineers"
     ];
     scope = "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
     shortName = "Everyone else";
