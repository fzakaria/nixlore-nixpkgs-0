From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/team-list: drop myself from sage team
Date: Sun, 16 Aug 2026 20:14:36 +0000
Message-ID: <553425.patch.cd083a9588a9@nixpkgs.nixlore.dev>
In-Reply-To: <553425@nixpkgs.nixlore.dev>
References: <553425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553425/commits/cd083a9588a9ee206f3a8a8e982bfbbcc3987de8
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not been actively maintaining SageMath in Nixpkgs for a while.
Mauricio Collares has been doing effectively all of the work.

Assisted-by: Claude Code (claude-opus-5)
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 00ed76cb4c96..936af58c22a2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -710,7 +710,6 @@ with lib.maintainers;
 
   sage = {
     members = [
-      timokau
       raskin
       collares
     ];
