From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers/matrix: rm inactive people
Date: Wed, 24 Jun 2026 21:22:57 +0000
Message-ID: <535079.patch.19dea33e1a4d@nixpkgs.nixlore.dev>
In-Reply-To: <535079@nixpkgs.nixlore.dev>
References: <535079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535079/commits/19dea33e1a4d0447b3aa3962ee6a18f2978517c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This list reflects the current reality better.

(cherry picked from commit 68b5ed676715901a2d8542103370693c2d732510)
---
 maintainers/team-list.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2d470cf0b927..c8da0faad380 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -507,8 +507,6 @@ with lib.maintainers;
   matrix = {
     members = [
       ma27
-      mguentner
-      dandellion
       nickcao
       teutat3s
       transcaffeine
