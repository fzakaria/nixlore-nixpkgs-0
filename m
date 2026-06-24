From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers/matrix: rm inactive people
Date: Wed, 24 Jun 2026 15:21:45 +0000
Message-ID: <534979.patch.68b5ed676715@nixpkgs.nixlore.dev>
In-Reply-To: <534979@nixpkgs.nixlore.dev>
References: <534979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534979/commits/68b5ed676715901a2d8542103370693c2d732510
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This list reflects the current reality better.
---
 maintainers/team-list.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 638ef8e58e9b..043e3f6336cd 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -506,8 +506,6 @@ with lib.maintainers;
   matrix = {
     members = [
       ma27
-      mguentner
-      dandellion
       nickcao
       teutat3s
       transcaffeine
