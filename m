From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] maintainers.teams: remove release-engineers form feature freez ping
Date: Tue, 28 Oct 2025 10:35:00 +0000
Message-ID: <456422.patch.01666006600b@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422/commits/01666006600b01d40cb1518bc97aba5dfda16eea
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this github team no longer exists

(cherry picked from commit be5db65b27cc3884d26e511861f16c793b37a516)
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index da91d4d93beb..8ff4084d06de 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -394,7 +394,6 @@ with lib.maintainers;
     members = [ ];
     githubTeams = [
       "nixpkgs-committers"
-      "release-engineers"
     ];
     scope = "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
     shortName = "Everyone else";
