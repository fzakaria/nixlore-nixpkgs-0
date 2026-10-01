From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/merge: indicate how to join nixos/nixpkgs-maintainers
Date: Thu, 01 Oct 2026 06:37:04 +0000
Message-ID: <568906.patch.6f23b56ff888@nixpkgs.nixlore.dev>
In-Reply-To: <568906@nixpkgs.nixlore.dev>
References: <568906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568906/commits/6f23b56ff8886ca27cf7f28cf8b18b71bf748d94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many simply never saw the invite email from github, and this error message is pretty unactionable.

It would also be a good idea to update the "About" description in https://github.com/orgs/NixOS/teams/nixpkgs-maintainers to indicate how to join.

(cherry picked from commit 470629541d71622b6200522d61ffe48ade9c150c)
---
 ci/github-script/merge.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 904cb3cbdd79..e73611f4810e 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -84,7 +84,7 @@ function runChecklist({
 
   if (user) {
     checklist[
-      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers).`
+      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) (_see [requesting a new invitation](https://github.com/NixOS/rfc39-record/blob/main/README.md#requesting-a-new-invitation)_).`
     ] = userIsMaintainer
     if (allByName) {
       // We can only determine the below, if all packages are in by-name, since
